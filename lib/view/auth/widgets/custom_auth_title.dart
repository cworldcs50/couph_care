import 'package:flutter/material.dart';
import '../../../core/classes/adaptive_layout.dart';
import '../../../core/constants/app_colors.dart';

class CustomAuthTitle extends StatelessWidget {
  const CustomAuthTitle({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      textScaler: TextScaler.linear(1.0),
      style: TextStyle(
        fontSize: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 12),
        color: AppColors.kTitleColor,
      ),
    );
  }
}
