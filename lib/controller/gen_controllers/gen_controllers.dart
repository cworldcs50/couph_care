import 'dart:io';
import 'dart:async';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:record/record.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../../core/network/request_status.dart';
import 'package:path_provider/path_provider.dart';
import '../../core/services/audio_classifier.dart';
import '../../core/constants/app_routes_name.dart';
import '../../core/functions/cache_if_user_auth.dart';
import '../../data/datasource/remote/auth/logout.dart';
import '../../core/classes/base_request_controller.dart';

class GenController extends BaseRequestController {
  Timer?           _recordingTimer;
  final RxString   label             = ''.obs;
  final RxDouble   confidence        = 0.0.obs;
  final RxInt      recordingSeconds  = 0.obs;
  final RxBool     isRecording       = false.obs;
  final RxBool     isProcessing      = false.obs;
  static const int _maxRecordSeconds = 6;
  final AudioRecorder _recorder      = AudioRecorder();

  // Binary classification scores
  final RxDouble healthyScore     = 0.0.obs;
  final RxDouble notHealthyScore  = 0.0.obs;

  @override
  void onClose() {
    _recorder.dispose();
    _recordingTimer?.cancel();
    super.onClose();
  }

  // ════════════════════════════════════════════════════════════════════
  // UPLOAD
  // ════════════════════════════════════════════════════════════════════

  Future<void> uploadAudio() async {
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['wav', 'mp3', 'm4a', 'aac'],
      );

      if (result != null) {
        isProcessing.value = true;
        label.value        = 'Analyzing…';
        _clearScores();

        final file       = File(result.files.single.path!);
        final prediction = await AudioClassifier().classifyAudio(file);

        _applyPrediction(prediction);
      }
    } catch (e) {
      Get.snackbar(
        'Error', 'Failed to pick or process audio: $e',
        backgroundColor: Colors.red, colorText: Colors.white,
      );
      log(e.toString());
    } finally {
      isProcessing.value = false;
    }
  }

  // ════════════════════════════════════════════════════════════════════
  // RECORD
  // ════════════════════════════════════════════════════════════════════

  Future<void> recordCough() async {
    if (isRecording.value) {
      await _stopRecordingAndClassify();
      return;
    }

    try {
      if (!await _recorder.hasPermission()) {
        Get.snackbar(
          'Permission Denied',
          'Microphone access is required to record cough.',
          backgroundColor: Colors.red, colorText: Colors.white,
        );
        return;
      }

      final tempDir  = await getTemporaryDirectory();
      final filePath =
          '${tempDir.path}/cough_${DateTime.now().millisecondsSinceEpoch}.wav';

      const config = RecordConfig(
        encoder: AudioEncoder.wav,
        sampleRate: 16000,
        numChannels: 1,
        bitRate: 256000,
      );

      await _recorder.start(config, path: filePath);

      isRecording.value     = true;
      recordingSeconds.value = 0;
      label.value           = '';
      confidence.value      = 0.0;
      _clearScores();

      _recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) async {
        recordingSeconds.value++;
        if (recordingSeconds.value >= _maxRecordSeconds) {
          await _stopRecordingAndClassify();
        }
      });
    } catch (e) {
      isRecording.value = false;
      Get.snackbar(
        'Error', 'Failed to start recording: $e',
        backgroundColor: Colors.red, colorText: Colors.white,
      );
      log('Recording error: $e');
    }
  }

  Future<void> _stopRecordingAndClassify() async {
    _recordingTimer?.cancel();
    _recordingTimer = null;

    try {
      final path = await _recorder.stop();
      isRecording.value = false;

      if (path == null) {
        Get.snackbar(
          'Error', 'Recording failed – no audio captured.',
          backgroundColor: Colors.red, colorText: Colors.white,
        );
        return;
      }

      isProcessing.value = true;
      label.value        = 'Analyzing…';

      final file       = File(path);
      final prediction = await AudioClassifier().classifyAudio(file);

      _applyPrediction(prediction);

      if (file.existsSync()) file.deleteSync();
    } catch (e) {
      Get.snackbar(
        'Error', 'Failed to process recording: $e',
        backgroundColor: Colors.red, colorText: Colors.white,
      );
      log('Stop recording error: $e');
    } finally {
      isProcessing.value = false;
    }
  }

  // ════════════════════════════════════════════════════════════════════
  // Helpers
  // ════════════════════════════════════════════════════════════════════

  void _applyPrediction(Map<String, dynamic> prediction) {
    label.value      = prediction['label']      ?? 'Unknown';
    confidence.value = (prediction['confidence'] ?? 0.0) * 100;

    final scores = prediction['scores'] as Map<String, dynamic>?;
    if (scores != null) {
      healthyScore.value    = ((scores['healthy']     ?? 0.0) as num).toDouble() * 100;
      notHealthyScore.value = ((scores['not_healthy'] ?? 0.0) as num).toDouble() * 100;
    }
  }

  void _clearScores() {
    healthyScore.value     = 0.0;
    notHealthyScore.value  = 0.0;
  }

  // ════════════════════════════════════════════════════════════════════
  // LOGOUT
  // ════════════════════════════════════════════════════════════════════

  Future<void> logout() async {
    if (!await checkOnline()) {
      Get.showSnackbar(const GetSnackBar(
        title: 'Error', message: 'You are offline!',
        backgroundColor: Colors.red,
      ));
      return;
    }

    setStatus(RequestStatus.loading);

    final result = await Logout()();

    result.fold(
      (error) {
        setStatus(RequestStatus.failure);
        Get.showSnackbar(GetSnackBar(
          title: error.title, message: error.message,
          backgroundColor: Colors.red,
        ));
      },
      (_) async {
        setStatus(RequestStatus.success);
        await cacheIfUserAuth(false);
        await Get.offAllNamed(AppRoutesName.rSignUp);
      },
    );
  }
}
