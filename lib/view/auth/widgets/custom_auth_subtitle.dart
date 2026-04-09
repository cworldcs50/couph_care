import 'package:flutter/material.dart';
import '../../../core/classes/adaptive_layout.dart';
import '../../../core/constants/app_colors.dart';

class CustomAuthSubtitle extends StatelessWidget {
  const CustomAuthSubtitle({required this.subtitle, super.key});

  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Text(
      subtitle,
      textScaler: TextScaler.linear(1.0),
      style: TextStyle(
        color: AppColors.grey,
        fontSize: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 12),
      ),
    );
  }
}
