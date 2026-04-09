import 'package:flutter/material.dart';
import '../../../core/classes/adaptive_layout.dart';
import '../../../core/constants/app_colors.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    required this.buttonTitle,
    required this.onPressed,
    super.key,
  });

  final String buttonTitle;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        alignment: Alignment.center,
        fixedSize: Size(
          AdaptiveLayout.getResponsiveFontSize(context, fontSize: 280),
          AdaptiveLayout.getResponsiveFontSize(context, fontSize: 20),
        ),
        minimumSize: Size(
          AdaptiveLayout.getResponsiveFontSize(context, fontSize: 50),
          AdaptiveLayout.getResponsiveFontSize(context, fontSize: 30),
        ),
        maximumSize: Size(
          AdaptiveLayout.getResponsiveFontSize(context, fontSize: 300),
          AdaptiveLayout.getResponsiveFontSize(context, fontSize: 40),
        ),
        backgroundColor: AppColors.kElevatedButtonColor,
        foregroundColor: const Color(0XFFFFFFFF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AdaptiveLayout.getResponsiveFontSize(context, fontSize: 8),
          ),
        ),
      ),
      child: Text(
        buttonTitle,
        style: TextStyle(
          fontSize: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 14),
        ),
        textScaler: TextScaler.linear(
          AdaptiveLayout.getResponsiveFontSize(context, fontSize: 1.0),
        ),
      ),
    );
  }
}
