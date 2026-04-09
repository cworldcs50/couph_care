import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../core/classes/adaptive_layout.dart';
import '../../core/constants/app_routes_name.dart';
import 'widgets/custom_sign_in_auth_form.dart';
import '../../core/constants/app_colors.dart';
import '../../core/classes/request_handler.dart';
import '../../core/constants/app_img_constants.dart';
import '../../controller/auth_controllers/sign_in_controller.dart';

class SignInView extends GetView<SignInController> {
  const SignInView({super.key});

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
                            fontSize: 220,
                          ),
                          width: AdaptiveLayout.getResponsiveFontSize(
                            context,
                            fontSize: 220,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 18,
                            ),
                          ),
                          child: CustomSignInAuthForm(
                            forgetPassword:
                                () async => await Get.toNamed(
                                  AppRoutesName.rForgetPassword,
                                ),
                            title: "Welcome Back",
                            authBtnTitle: "Sign In",
                            btnTitleAuthRow: "Sign Up",
                            authBtn: controller.signIn,
                            formKey: controller.signInFormKey,
                            redirectTo: controller.redirectTo,
                            emailValidator: controller.emailValidator,
                            questionAuthRow: "Don't have an account?",
                            emailController: controller.emailController,
                            passwordValidator: controller.passwordValidator,
                            passwordController: controller.passwordController,
                            subtitle: "Sign in to continue using FloraVision",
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
