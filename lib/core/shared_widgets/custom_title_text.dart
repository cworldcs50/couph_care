import '../constants/app_colors.dart';
import 'package:flutter/material.dart';
import '../classes/adaptive_layout.dart';

class CustomTitle extends StatelessWidget {
  const CustomTitle({
    required this.title,
    required this.textScaleFactor,
    super.key,
  });

  final String title;
  final double textScaleFactor;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      textScaler: TextScaler.linear(textScaleFactor),
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 30),
        fontWeight: FontWeight.bold,
        color: AppColors.kTitleColor,
      ),
    );
  }
}
