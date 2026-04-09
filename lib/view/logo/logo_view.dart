import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../core/classes/adaptive_layout.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_img_constants.dart';
import '../../controller/logo_view_controllers/logo_view_controller.dart';

class LogoView extends StatelessWidget {
  const LogoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      body: GetBuilder<LogoViewController>(
        builder: (controller) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                stops: [0.0, 0.5, 1.0],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF1E3A8A),
                  Color(0xFF14B8A6),
                  Color(0xFF1E3A8A),
                ],
              ),
            ),
            child: Center(
              child: AnimatedOpacity(
                opacity: controller.isVisible ? 1.0 : 0.0,
                onEnd: controller.oEnd,
                duration: controller.duration,
                curve: Curves.easeOut,
                child: Image.asset(
                  AppImgConstants.kLogo,
                  width: AdaptiveLayout.getResponsiveFontSize(
                    context,
                    fontSize: 600,
                  ),
                  height: AdaptiveLayout.getResponsiveFontSize(
                    context,
                    fontSize: 600,
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
