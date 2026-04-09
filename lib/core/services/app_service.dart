import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'audio_classifier.dart';
import '../functions/is_online.dart';

class AppServices extends GetxService {
  late final List<String> labels;
  late final SharedPreferences appSharedPrefs;

  Future<AppServices> init() async {
    appSharedPrefs = await SharedPreferences.getInstance();

    final String labelFile = await rootBundle.loadString(
      "assets/model/labels.txt",
    );

    labels =
        labelFile
            .split('\n')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();

    if (await isOnline()) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }

    // Initialize the audio CNN model
    await AudioClassifier().init();

    return this;
  }
}

Future<void> initServices() async {
  await Get.putAsync(() => AppServices().init());
}
