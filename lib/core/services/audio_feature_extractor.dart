import 'dart:math' as math;
import 'dart:typed_data';
import 'package:fftea/fftea.dart';

class AudioFeatureExtractor {
  static const int sr = 16000;
  static const int nFft = 1024;
  static const int hopLength = 256;
  static const int nMels = 64;
  static const int imgSize = 96;
  static const int inputSeconds = 3;
  static const int inputLength = sr * inputSeconds; // 48000

  static Float32List extractFeatures(List<double> audio) {
    if (audio.isEmpty) return Float32List(0);
    
    // 1. Pad audio with reflect mode (length 512 on both sides)
    final int padLen = nFft ~/ 2;
    List<double> padded = List.filled(audio.length + padLen * 2, 0.0);
    
    // Copy center
    for (int i = 0; i < audio.length; i++) {
      padded[padLen + i] = audio[i];
    }
    // Reflect left
    for (int i = 0; i < padLen; i++) {
        padded[padLen - 1 - i] = audio.length > i + 1 ? audio[i + 1] : 0.0;
    }
    // Reflect right
    for (int i = 0; i < padLen; i++) {
        int audioIdx = audio.length - 2 - i;
        padded[padLen + audio.length + i] = audioIdx >= 0 ? audio[audioIdx] : 0.0;
    }

    // 2. STFT
    final window = _createHannWindow(nFft);
    final fft = FFT(nFft);
    int numFrames = (padded.length - nFft) ~/ hopLength + 1;
    
    final stftPower = List.generate(numFrames, (_) => List.filled(nFft ~/ 2 + 1, 0.0));
    
    for (int i = 0; i < numFrames; i++) {
      int start = i * hopLength;
      Float64List frame = Float64List(nFft);
      for (int j = 0; j < nFft; j++) {
        frame[j] = padded[start + j] * window[j];
      }
      final out = fft.realFft(frame);
      final outFlat = out.buffer.asFloat64List();
      for (int k = 0; k <= nFft ~/ 2; k++) {
        double re = outFlat[2 * k];
        double im = outFlat[2 * k + 1];
        stftPower[i][k] = re * re + im * im;
      }
    }

    // 3. Mel Filterbank
    final melBasis = _createMelFilterbank();
    final melSpec = List.generate(numFrames, (_) => List.filled(nMels, 0.0));
    
    for (int i = 0; i < numFrames; i++) {
      for (int m = 0; m < nMels; m++) {
        double sum = 0.0;
        for (int k = 0; k <= nFft ~/ 2; k++) {
          sum += stftPower[i][k] * melBasis[m][k];
        }
        melSpec[i][m] = sum;
      }
    }

    // 4. Power to DB
    double maxVal = -double.infinity;
    for (int i = 0; i < numFrames; i++) {
      for (int m = 0; m < nMels; m++) {
        if (melSpec[i][m] > maxVal) {
          maxVal = melSpec[i][m];
        }
      }
    }
    
    final amin = 1e-10;
    final topDb = 80.0;
    final refDb = 10.0 * math.log(math.max(amin, maxVal)) / math.ln10;
    
    double minDb = double.infinity;
    double actualMaxDb = -double.infinity;
    
    final melDb = List.generate(numFrames, (_) => List.filled(nMels, 0.0));
    for (int i = 0; i < numFrames; i++) {
      for (int m = 0; m < nMels; m++) {
        double v = melSpec[i][m];
        double stdb = 10.0 * math.log(math.max(amin, v)) / math.ln10;
        stdb -= refDb;
        stdb = math.max(stdb, -topDb);
        melDb[i][m] = stdb;
        if (stdb < minDb) minDb = stdb;
        if (stdb > actualMaxDb) actualMaxDb = stdb;
      }
    }

    // 5. Min-max normalize
    double range = (actualMaxDb - minDb) + 1e-6;
    for (int i = 0; i < numFrames; i++) {
      for (int m = 0; m < nMels; m++) {
        melDb[i][m] = (melDb[i][m] - minDb) / range;
      }
    }

    // 6. Resize bilinearly to 96x96
    // python librosa shape is (n_mels, t) -> (64, 188)
    // so width=188, height=64 in image terms. cv2.resize((96, 96))
    // We want output[96][96].
    // melDb is indexed as melDb[frame][mel], i.e., melDb[x][y]
    final resized = List.generate(imgSize, (_) => List.filled(imgSize, 0.0));
    for (int y = 0; y < imgSize; y++) {
      for (int x = 0; x < imgSize; x++) {
        // x corresponds to frame in original (width = numFrames)
        // y corresponds to mel in original (height = nMels)
        double gx = x * (numFrames - 1) / (imgSize - 1);
        double gy = y * (nMels - 1) / (imgSize - 1);
        int ix = gx.floor();
        int iy = gy.floor();
        ix = math.min(ix, numFrames - 2);
        iy = math.min(iy, nMels - 2);
        if (ix < 0) ix = 0;
        if (iy < 0) iy = 0;

        double dx = gx - ix;
        double dy = gy - iy;

        double p00 = melDb[ix][iy];
        double p10 = melDb[ix + 1][iy];
        double p01 = melDb[ix][iy + 1];
        double p11 = melDb[ix + 1][iy + 1];

        double r0 = p00 * (1.0 - dx) + p10 * dx;
        double r1 = p01 * (1.0 - dx) + p11 * dx;
        double val = r0 * (1.0 - dy) + r1 * dy;

        resized[x][y] = val;
      }
    }

    // 7. Stack to (96, 96, 3) 
    final Float32List outTensor = Float32List(imgSize * imgSize * 3);
    int idx = 0;
    // TFLite input shape is [1, 96, 96, 3].
    // We should write it as row-major: y (0..95), x (0..95), c (0..2)
    // Wait, in Python, original is (64, 188). 
    // cv2.resize to (96, 96) produces shape (96, 96). 
    // It's still (96, 96) where first dimension is height (mels).
    for (int y = 0; y < imgSize; y++) {
      for (int x = 0; x < imgSize; x++) {
        // Since cv2 outputs (rows, cols) -> (height, width)
        // So for row y and col x:
        double val = resized[x][y];
        outTensor[idx++] = val;
        outTensor[idx++] = val;
        outTensor[idx++] = val;
      }
    }

    return outTensor;
  }

  static List<double> _createHannWindow(int n) {
    return List.generate(n, (i) => 0.5 - 0.5 * math.cos(2.0 * math.pi * i / n));
  }

  static List<List<double>> _createMelFilterbank() {
    double hzToMel(double hz) {
      if (hz >= 1000.0) {
         return 15.0 + math.log(hz / 1000.0) / 0.06875177742094912;
      } else {
         return hz / (200.0 / 3.0);
      }
    }
    
    double melToHz(double mel) {
      if (mel >= 15.0) {
         return 1000.0 * math.exp(0.06875177742094912 * (mel - 15.0));
      } else {
         return mel * (200.0 / 3.0);
      }
    }

    double melMin = hzToMel(0.0);
    double melMax = hzToMel(sr / 2.0);

    List<double> melPts = List.generate(nMels + 2, (i) => melMin + (melMax - melMin) * i / (nMels + 1));
    List<double> hzPts = melPts.map((m) => melToHz(m)).toList();
    
    int numBins = nFft ~/ 2 + 1;
    List<double> binFreqs = List.generate(numBins, (i) => i * sr / nFft);
        
    List<List<double>> weights = List.generate(nMels, (_) => List.filled(numBins, 0.0));
        
    for (int i = 0; i < nMels; i++) {
       double fPrev = hzPts[i];
       double fCent = hzPts[i + 1];
       double fNext = hzPts[i + 2];
       
       for (int j = 0; j < numBins; j++) {
          double f = binFreqs[j];
          if (f > fPrev && f < fNext) {
             double lower = (f - fPrev) / (fCent - fPrev);
             double upper = (fNext - f) / (fNext - fCent);
             double w = math.min(lower, upper);
             double enorm = 2.0 / (fNext - fPrev);
             weights[i][j] = w * enorm;
          }
       }
    }
    return weights;
  }
}
