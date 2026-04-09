import 'app_binding.dart';
import 'package:get/get.dart';
import 'core/routes/app_pages.dart';
import 'package:flutter/material.dart';

class CouphCare extends StatelessWidget {
  const CouphCare({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: GetMaterialApp(
        getPages: appPages,
        initialBinding: AppBinding(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
