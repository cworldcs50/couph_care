import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../core/classes/request_handler.dart';
import '../../core/constants/app_colors.dart';
import '../../core/classes/adaptive_layout.dart';
import '../../controller/auth_controllers/forget_password_controller.dart';

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ForgetPasswordController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppColors.kBackgroundColor,
          body: RequestHandlerView(
            status: controller.requestStatus.value,
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AdaptiveLayout.getResponsiveFontSize(
                    context,
                    fontSize: 16,
                  ),
                ),
                child: Column(
                  spacing: AdaptiveLayout.getResponsiveFontSize(
                    context,
                    fontSize: 16,
                  ),
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Forget Password",
                      style: TextStyle(
                        fontSize: AdaptiveLayout.getResponsiveFontSize(
                          context,
                          fontSize: 24,
                        ),
                        fontWeight: FontWeight.bold,
                        color: AppColors.kPrimaryColor,
                      ),
                    ),
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your email";
                        }
                        return null;
                      },
                      controller: controller.emailController,
                      onFieldSubmitted:
                          (_) async => await controller.forgetPassword(),
                      keyboardType: TextInputType.emailAddress,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      style: const TextStyle(color: Colors.black),
                      cursorColor: Colors.black,
                      decoration: InputDecoration(
                        filled: true,
                        hintText: "Enter your email",
                        fillColor: Colors.grey.shade300,
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(
                            AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(
                            AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(
                            AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        hintStyle: TextStyle(
                          color: AppColors.grey,
                          fontSize: AdaptiveLayout.getResponsiveFontSize(
                            context,
                            fontSize: 14,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          gapPadding: 0.0,
                          borderRadius: BorderRadius.circular(
                            AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 10,
                            ),
                          ),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          gapPadding: 0.0,
                          borderRadius: BorderRadius.circular(
                            AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 10,
                            ),
                          ),
                          borderSide: BorderSide(
                            color: Colors.grey,
                            width: AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 2,
                            ),
                          ),
                        ),
                        contentPadding: EdgeInsetsDirectional.symmetric(
                          vertical: AdaptiveLayout.getResponsiveFontSize(
                            context,
                            fontSize: 8,
                          ),
                          horizontal: AdaptiveLayout.getResponsiveFontSize(
                            context,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
