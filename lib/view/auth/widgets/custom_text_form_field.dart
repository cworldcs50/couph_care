import 'package:flutter/material.dart';
import '../../../core/classes/adaptive_layout.dart';
import '../../../core/constants/app_colors.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.title,
    required this.hintText,
    required this.validator,
    required this.controller,
    this.obscureText = false,
    required this.textInputType,
  });

  final bool obscureText;
  final String title, hintText;
  final TextInputType textInputType;
  final TextEditingController controller;
  final String? Function(String?) validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Text(
              title,
              textScaler: TextScaler.linear(1.0),
              style: TextStyle(
                color: AppColors.black,
                fontSize: AdaptiveLayout.getResponsiveFontSize(
                  context,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 5),
        ),
        TextFormField(
          validator: validator,
          controller: controller,
          obscureText: obscureText,
          keyboardType: textInputType,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          style: const TextStyle(color: Colors.black),
          cursorColor: Colors.black,
          decoration: InputDecoration(
            filled: true,
            hintText: hintText,
            fillColor: Colors.grey.shade300,
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(
                AdaptiveLayout.getResponsiveFontSize(context, fontSize: 10),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(
                AdaptiveLayout.getResponsiveFontSize(context, fontSize: 10),
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(
                AdaptiveLayout.getResponsiveFontSize(context, fontSize: 10),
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
                AdaptiveLayout.getResponsiveFontSize(context, fontSize: 10),
              ),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              gapPadding: 0.0,
              borderRadius: BorderRadius.circular(
                AdaptiveLayout.getResponsiveFontSize(context, fontSize: 10),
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
    );
  }
}
