import 'package:flutter/material.dart';
import '../classes/adaptive_layout.dart';
import '../constants/app_colors.dart';

class CustomDescription extends StatelessWidget {
  const CustomDescription({
    required this.description,
    required this.textScaleFactor,
    super.key,
  });

  final String description;
  final double textScaleFactor;

  @override
  Widget build(BuildContext context) {
    return Text(
      description,
      textAlign: TextAlign.center,
      textScaler: TextScaler.linear(textScaleFactor),
      style: TextStyle(
        fontSize: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 20),
        color: AppColors.kDescriptionColor,
      ),
    );
  }
}
