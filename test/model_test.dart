import 'dart:developer';

import 'package:flutter_test/flutter_test.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'dart:io';

void main() {
  test('model shapes', () async {
    final interpreter = Interpreter.fromFile(File('assets/model/audio_cnn_model.tflite'));
    
    log('INPUT:');
    for (var tensor in interpreter.getInputTensors()) {
      log('${tensor.name}: ${tensor.shape} - ${tensor.type}');
    }

    log('OUTPUT:');
    for (var tensor in interpreter.getOutputTensors()) {
      log('${tensor.name}: ${tensor.shape} - ${tensor.type}');
    }
  });
}
