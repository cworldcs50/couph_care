import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:developer';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'audio_feature_extractor.dart';

/// AudioClassifier handles the TFLite model for binary cough classification.
/// It classifies audio as 'healthy' (0) or 'not_healthy' (1).
class AudioClassifier {
  AudioClassifier._();
  static final AudioClassifier _instance = AudioClassifier._();
  factory AudioClassifier() => _instance;

  Interpreter? _interpreter;

  // Constants aligned with the Colab notebook and AudioFeatureExtractor
  static const List<String> classNames = ['healthy', 'not_healthy'];
  static const int targetSR = AudioFeatureExtractor.sr;
  static const int inputSeconds = AudioFeatureExtractor.inputSeconds;
  static const int inputLength = AudioFeatureExtractor.inputLength;
  static const int cropStep = inputLength ~/ 4;
  static const int imgSize = AudioFeatureExtractor.imgSize;

  // Updated model asset path to match the improved binary model
  static const String _modelAsset =
      'assets/model/new_model/binary_cough_model_improved_fp16.tflite';

  /// Initializes the TFLite interpreter.
  Future<void> init() async {
    if (_interpreter != null) return;
    try {
      _interpreter = await Interpreter.fromAsset(_modelAsset);
      _interpreter!.allocateTensors();
      log('✓ AudioClassifier – TFLite model loaded successfully');

      final inputShape = _interpreter!.getInputTensors().first.shape;
      final outputShape = _interpreter!.getOutputTensors().first.shape;
      log('  TFLite Input Shape: $inputShape');
      log('  TFLite Output Shape: $outputShape');
    } catch (e) {
      log('✗ AudioClassifier initialization error: $e');
      rethrow;
    }
  }

  /// Closes the interpreter and releases resources.
  void dispose() {
    _interpreter?.close();
    _interpreter = null;
    log('✓ AudioClassifier disposed');
  }

  /// Classifies the provided [audioFile] and returns a map with results.
  Future<Map<String, dynamic>> classifyAudio(File audioFile) async {
    if (_interpreter == null) await init();

    try {
      if (!audioFile.existsSync()) return _error('Audio file not found');
      if (audioFile.lengthSync() < 100) return _error('Audio file is too small');
      
      final pathLower = audioFile.path.toLowerCase();
      if (!pathLower.endsWith('.wav')) {
        return _error('Only WAV files are supported for local classification');
      }

      // 1. Decode WAV file to PCM samples
      final decoded = _decodeWav(audioFile);
      if (decoded.samples.isEmpty) return _error('Failed to decode WAV samples');

      // 2. Preprocess: Crop to highest energy and normalize
      final waveform = _prepareWaveform(decoded.samples);
      final peak = waveform.fold<double>(0.0, (m, v) => math.max(m, v.abs()));
      if (peak < 0.005) {
        return {
          'label': 'Unknown',
          'confidence': 0.0,
          'scores': {
            'healthy': 0.0,
            'not_healthy': 0.0,
          },
          'success': true,
        };
      }

      // 3. Feature Extraction: Mel Spectrogram
      final featureList = AudioFeatureExtractor.extractFeatures(waveform);
      if (featureList.length != imgSize * imgSize * 3) {
        return _error('Feature extraction size mismatch: ${featureList.length}');
      }

      // 4. Prepare Input Tensor [1, 96, 96, 3]
      // We use a flattened Float32List for better performance with tflite_flutter
      final inputBuffer = Float32List(1 * imgSize * imgSize * 3);
      for (int i = 0; i < featureList.length; i++) {
        inputBuffer[i] = featureList[i];
      }
      final inputTensor = inputBuffer.reshape([1, imgSize, imgSize, 3]);

      // 5. Prepare Output Tensor [1, 1] for sigmoid output
      final outputTensor = List.generate(1, (_) => List.filled(1, 0.0));

      // 6. Run Inference
      _interpreter!.run(inputTensor, outputTensor);

      // 7. Process Results
      // Sigmoid output: 0.0 (healthy) to 1.0 (not_healthy)
      double notHealthyProb = outputTensor[0][0].clamp(0.0, 1.0);
      double healthyProb = 1.0 - notHealthyProb;

      String label = notHealthyProb >= 0.5 ? 'not_healthy' : 'healthy';
      double confidence = notHealthyProb >= 0.5 ? notHealthyProb : healthyProb;

      log('✓ Classification result: $label (${(confidence * 100).toStringAsFixed(2)}%)');
      log('  - Healthy: ${(healthyProb * 100).toStringAsFixed(2)}%');
      log('  - Not Healthy: ${(notHealthyProb * 100).toStringAsFixed(2)}%');

      return {
        'label': label,
        'confidence': confidence,
        'scores': {
          'healthy': healthyProb,
          'not_healthy': notHealthyProb,
        },
        'success': true,
      };
    } catch (e) {
      log('✗ Classification error: $e');
      return _error('Classification failed: ${e.toString()}');
    }
  }

  Map<String, dynamic> _error(String message) => {
        'label': 'Error',
        'error': message,
        'confidence': 0.0,
        'success': false,
      };

  // ─── WAV Decoding Logic ───────────────────────────────────────────────────

  _DecodedWav _decodeWav(File wavFile) {
    final bytes = wavFile.readAsBytesSync();
    if (bytes.length < 44) return _DecodedWav([], targetSR);

    final byteData = ByteData.sublistView(Uint8List.fromList(bytes));

    final riff = String.fromCharCodes(bytes.sublist(0, 4));
    final wave = String.fromCharCodes(bytes.sublist(8, 12));
    if (riff != 'RIFF' || wave != 'WAVE') {
      log('✗ Invalid WAV header');
      return _DecodedWav([], targetSR);
    }

    int offset = 12;
    int audioFormat = 1;
    int sampleRate = targetSR;
    int numChannels = 1;
    int bitsPerSample = 16;
    int dataOffset = 0;
    int dataSize = 0;

    // Parse chunks to find 'fmt ' and 'data'
    while (offset + 8 <= bytes.length) {
      final chunkId = String.fromCharCodes(bytes.sublist(offset, offset + 4));
      final chunkSize = byteData.getUint32(offset + 4, Endian.little);

      if (chunkId == 'fmt ') {
        audioFormat = byteData.getUint16(offset + 8, Endian.little);
        numChannels = byteData.getUint16(offset + 10, Endian.little);
        sampleRate = byteData.getUint32(offset + 12, Endian.little);
        bitsPerSample = byteData.getUint16(offset + 22, Endian.little);
      } else if (chunkId == 'data') {
        dataOffset = offset + 8;
        dataSize = chunkSize;
        break;
      }

      offset += 8 + chunkSize;
      if (chunkSize.isOdd) offset++;
    }

    if (dataOffset == 0 || dataSize == 0) {
      log('✗ No audio data chunk found');
      return _DecodedWav([], sampleRate);
    }

    if (dataOffset + dataSize > bytes.length) {
      dataSize = bytes.length - dataOffset;
    }

    final bytesPerSample = bitsPerSample ~/ 8;
    if (bytesPerSample <= 0 || numChannels <= 0) {
      return _DecodedWav([], sampleRate);
    }

    final totalFrames = dataSize ~/ (bytesPerSample * numChannels);
    final mono = List<double>.filled(totalFrames, 0.0);

    for (int i = 0; i < totalFrames; i++) {
      double sum = 0.0;
      for (int ch = 0; ch < numChannels; ch++) {
        final sampleOffset =
            dataOffset + (i * numChannels + ch) * bytesPerSample;
        if (sampleOffset + bytesPerSample > bytes.length) continue;

        double val;
        if (audioFormat == 3 && bitsPerSample == 32) {
          val = byteData.getFloat32(sampleOffset, Endian.little).toDouble();
        } else {
          switch (bitsPerSample) {
            case 8:
              val = (bytes[sampleOffset] - 128) / 128.0;
              break;
            case 16:
              val = byteData.getInt16(sampleOffset, Endian.little) / 32768.0;
              break;
            case 24:
              int raw = bytes[sampleOffset] |
                  (bytes[sampleOffset + 1] << 8) |
                  (bytes[sampleOffset + 2] << 16);
              if (raw & 0x800000 != 0) raw |= ~0xFFFFFF;
              val = raw / 8388608.0;
              break;
            case 32:
              val =
                  byteData.getInt32(sampleOffset, Endian.little) / 2147483648.0;
              break;
            default:
              log('✗ Unsupported bit depth: $bitsPerSample');
              return _DecodedWav([], sampleRate);
          }
        }
        sum += val;
      }
      mono[i] = sum / numChannels;
    }

    if (sampleRate != targetSR) {
      return _DecodedWav(_resample(mono, sampleRate, targetSR), targetSR);
    }
    return _DecodedWav(mono, sampleRate);
  }

  List<double> _resample(List<double> input, int fromRate, int toRate) {
    if (input.isEmpty || fromRate == toRate) return input;
    final ratio = fromRate / toRate;
    final outputLen = (input.length / ratio).round();
    final output = List<double>.filled(outputLen, 0.0);
    for (int i = 0; i < outputLen; i++) {
      final src = i * ratio;
      final left = src.floor();
      final right = math.min(left + 1, input.length - 1);
      final frac = src - left;
      output[i] = input[left] * (1.0 - frac) + input[right] * frac;
    }
    return output;
  }

  // ─── Preprocessing Logic ──────────────────────────────────────────────────

  List<double> _prepareWaveform(List<double> wav) {
    final cropped = _highestEnergyCrop(wav, inputLength);
    final normalized = _normalizeByPeak(cropped);
    return normalized;
  }

  List<double> _highestEnergyCrop(List<double> wav, int targetLen) {
    if (wav.isEmpty) return List<double>.filled(targetLen, 0.0);

    if (wav.length < targetLen) {
      final out = List<double>.filled(targetLen, 0.0);
      final left = (targetLen - wav.length) ~/ 2;
      for (int i = 0; i < wav.length; i++) {
        out[left + i] = wav[i];
      }
      return out;
    }

    if (wav.length == targetLen) return List<double>.from(wav);

    final numFrames = ((wav.length - targetLen) ~/ cropStep) + 1;
    double bestEnergy = -1.0;
    int bestStart = 0;

    for (int i = 0; i < numFrames; i++) {
      final start = i * cropStep;
      double energy = 0.0;
      for (int j = 0; j < targetLen; j++) {
        final v = wav[start + j];
        energy += v * v;
      }
      if (energy > bestEnergy) {
        bestEnergy = energy;
        bestStart = start;
      }
    }

    return wav.sublist(bestStart, bestStart + targetLen);
  }

  List<double> _normalizeByPeak(List<double> wav) {
    final peak = wav.fold<double>(0.0, (m, v) => math.max(m, v.abs()));
    final denom = peak + 1e-6;
    return wav.map((v) => v / denom).toList();
  }
}

class _DecodedWav {
  final List<double> samples;
  final int sampleRate;
  _DecodedWav(this.samples, this.sampleRate);
}
