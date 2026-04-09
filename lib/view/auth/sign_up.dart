import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import 'widgets/custom_sign_up_auth_form.dart';
import '../../core/classes/adaptive_layout.dart';
import '../../core/classes/request_handler.dart';
import '../../core/constants/app_img_constants.dart';
import '../../controller/auth_controllers/sign_up_controller.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      body: Obx(() {
        return Center(
          child: CustomScrollView(
            shrinkWrap: true,
            slivers: [
              SliverToBoxAdapter(
                child: RequestHandlerView(
                  onRetry: controller.onRetry,
                  status: controller.requestStatus.value,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          AppImgConstants.kLogo,
                          height: AdaptiveLayout.getResponsiveFontSize(
                            context,
                            fontSize: 300,
                          ),
                          width: AdaptiveLayout.getResponsiveFontSize(
                            context,
                            fontSize: 300,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 18,
                            ),
                          ),
                          child: CustomSignUpAuthForm(
                            usernameController: controller.usernameController,
                            usernameValidator: controller.usernameValidator,
                            authBtnTitle: "Sign Up",
                            title: "Create Account",
                            btnTitleAuthRow: "Sign in",
                            authBtn: controller.signUp,
                            formKey: controller.signUpFormKey,
                            redirectTo: controller.redirectTo,
                            emailValidator: controller.emailValidator,
                            questionAuthRow: "Already have an account?",
                            emailController: controller.emailController,
                            passwordValidator: controller.passwordValidator,
                            passwordController: controller.passwordController,
                            subtitle:
                                "Sign up to start identifying flower diseases",
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
