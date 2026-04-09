import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../core/classes/adaptive_layout.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/datasource/static/on_boarding_data.dart';
import '../../../controller/on_boarding_view_controllers/on_boarding_controller.dart';

class CustomSlider extends StatelessWidget {
  const CustomSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnBoardingController>(
      builder: (controller) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            onboardingData.length,
            (index) => AnimatedContainer(
              height: AdaptiveLayout.getResponsiveFontSize(
                context,
                fontSize: 7,
              ),
              margin: EdgeInsets.only(
                right: AdaptiveLayout.getResponsiveFontSize(
                  context,
                  fontSize: 10,
                ),
              ),
              decoration: BoxDecoration(
                color:
                    controller.currentPageIndex == index
                        ? AppColors.kElevatedButtonColor
                        : AppColors.lightGrey,
                borderRadius: BorderRadius.circular(
                  AdaptiveLayout.getResponsiveFontSize(context, fontSize: 10),
                ),
              ),
              duration: const Duration(milliseconds: 1200),
              width:
                  controller.currentPageIndex == index
                      ? AdaptiveLayout.getResponsiveFontSize(
                        context,
                        fontSize: 30,
                      )
                      : AdaptiveLayout.getResponsiveFontSize(
                        context,
                        fontSize: 10,
                      ),
            ),
          ),
        );
      },
    );
  }
}
