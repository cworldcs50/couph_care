import 'package:get/get.dart';
import '../../data/datasource/static/on_boarding_data.dart';
import 'widgets/custom_slider.dart';
import 'package:flutter/material.dart';
import 'widgets/custom_page_view.dart';
import 'widgets/custom_elevated_button.dart';
import '../../core/constants/app_colors.dart';
import '../../core/classes/adaptive_layout.dart';
import '../../controller/on_boarding_view_controllers/on_boarding_controller.dart';

class OnboardingView extends GetView<OnBoardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Flexible(
            flex: 16,
            child: CustomPageView(
              next: controller.next,
              onPageChanged: controller.onPageChanged,
              pageController: controller.pageController,
            ),
          ),
          const Spacer(),
          const CustomSlider(),
          const Spacer(),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AdaptiveLayout.getResponsiveFontSize(
                context,
                fontSize: 10,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GetBuilder<OnBoardingController>(
                    builder: (controller) {
                      return ElevatedButton(
                        onPressed: controller.previous,
                        style: ElevatedButton.styleFrom(
                          alignment: Alignment.center,
                          fixedSize: Size(
                            AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 280,
                            ),
                            AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 20,
                            ),
                          ),
                          minimumSize: Size(
                            AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 50,
                            ),
                            AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 30,
                            ),
                          ),
                          maximumSize: Size(
                            AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 300,
                            ),
                            AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 40,
                            ),
                          ),
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0XFF374151),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AdaptiveLayout.getResponsiveFontSize(
                                context,
                                fontSize: 8,
                              ),
                            ),
                          ),
                        ),
                        child: Text(
                          controller.currentPageIndex == 0 ? "Skip" : "Back",
                          style: TextStyle(
                            fontSize: AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 14,
                            ),
                          ),
                          textScaler: TextScaler.linear(
                            AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 1.0,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(
                  width: AdaptiveLayout.getResponsiveFontSize(
                    context,
                    fontSize: 10,
                  ),
                ),
                Expanded(
                  child: GetBuilder<OnBoardingController>(
                    builder: (controller) {
                      return CustomElevatedButton(
                        buttonTitle:
                            controller.currentPageIndex ==
                                    onboardingData.length - 1
                                ? "Get Started >"
                                : "Next >",
                        onPressed: controller.next,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 10),
          ),
        ],
      ),
    );
  }
}
