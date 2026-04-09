import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../core/constants/app_routes_name.dart';
import '../../core/classes/base_request_controller.dart';
import '../../data/datasource/remote/auth/forget_password.dart';

class ForgetPasswordController extends BaseRequestController {
  late final ForgetPassword _forgetPassword;
  late TextEditingController emailController;

  @override
  void onInit() {
    _forgetPassword = ForgetPassword();
    emailController = TextEditingController();
    super.onInit();
  }

  Future<void> forgetPassword() async {
    if (!await checkOnline()) {
      update();
      return;
    }
    final result = await _forgetPassword(email: emailController.text);

    result.fold((error) => Get.snackbar(error.title, error.message), (_) async {
      Get.snackbar(
        "Success",
        "reset password link has been sent to your email",
      );
      await Get.offAllNamed(AppRoutesName.rSignIn);
    });

    update();
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
}
