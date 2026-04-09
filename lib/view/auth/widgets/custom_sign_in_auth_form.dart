import '../../../core/classes/adaptive_layout.dart';
import 'custom_auth_title.dart';
import 'custom_auth_subtitle.dart';
import 'custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'custom_auth_question_row.dart';
import '../../../core/constants/app_colors.dart';

class CustomSignInAuthForm extends StatelessWidget {
  const CustomSignInAuthForm({
    super.key,
    required this.title,
    required this.subtitle,
    required this.authBtn,
    required this.redirectTo,
    required this.authBtnTitle,
    required this.btnTitleAuthRow,
    required this.questionAuthRow,
    required this.emailController,
    required this.passwordController,
    required this.emailValidator,
    required this.passwordValidator,
    required this.formKey,
    required this.forgetPassword,
  });

  final GlobalKey<FormState> formKey;
  final void Function() authBtn, redirectTo;
  final void Function() forgetPassword;
  final TextEditingController emailController, passwordController;
  final String? Function(String?) emailValidator, passwordValidator;
  final String title, subtitle, authBtnTitle, btnTitleAuthRow, questionAuthRow;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 10,
      borderRadius: BorderRadius.circular(
        AdaptiveLayout.getResponsiveFontSize(context, fontSize: 16),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AdaptiveLayout.getResponsiveFontSize(
            context,
            fontSize: 25,
          ),
        ),
        child: Form(
          key: formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: AdaptiveLayout.getResponsiveFontSize(
                  context,
                  fontSize: 15,
                ),
              ),
              CustomAuthTitle(title: title),
              SizedBox(
                height: AdaptiveLayout.getResponsiveFontSize(
                  context,
                  fontSize: 5,
                ),
              ),
              CustomAuthSubtitle(subtitle: subtitle),
              SizedBox(
                height: AdaptiveLayout.getResponsiveFontSize(
                  context,
                  fontSize: 20,
                ),
              ),
              CustomTextFormField(
                title: "Email",
                validator: emailValidator,
                controller: emailController,
                hintText: "Enter your email",
                textInputType: TextInputType.emailAddress,
              ),
              SizedBox(
                height: AdaptiveLayout.getResponsiveFontSize(
                  context,
                  fontSize: 12,
                ),
              ),
              CustomTextFormField(
                title: "Password",
                obscureText: true,
                validator: passwordValidator,
                hintText: "Enter your password",
                controller: passwordController,
                textInputType: TextInputType.visiblePassword,
              ),
              SizedBox(
                height: AdaptiveLayout.getResponsiveFontSize(
                  context,
                  fontSize: 10,
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: forgetPassword,
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: AppColors.kPrimaryColor,
                      fontSize: AdaptiveLayout.getResponsiveFontSize(
                        context,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: authBtn,
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AdaptiveLayout.getResponsiveFontSize(
                        context,
                        fontSize: 10,
                      ),
                    ),
                  ),
                  fixedSize: Size(
                    AdaptiveLayout.getResponsiveFontSize(
                      context,
                      fontSize: 300,
                    ),
                    AdaptiveLayout.getResponsiveFontSize(context, fontSize: 10),
                  ),
                  foregroundColor: Colors.white,
                  backgroundColor: AppColors.kPrimaryColor,
                ),
                child: Text(
                  authBtnTitle,
                  textScaler: TextScaler.linear(1.0),
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
              SizedBox(
                height: AdaptiveLayout.getResponsiveFontSize(
                  context,
                  fontSize: 15,
                ),
              ),
              CustomAuthQuestionRow(
                redirectTo: redirectTo,
                btnTitle: btnTitleAuthRow,
                question: questionAuthRow,
              ),
              SizedBox(
                height: AdaptiveLayout.getResponsiveFontSize(
                  context,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
