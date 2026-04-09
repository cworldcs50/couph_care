import 'package:flutter/material.dart';
import '../../../data/datasource/static/on_boarding_data.dart';
import 'onboarding_body.dart';

class CustomPageView extends StatelessWidget {
  const CustomPageView({
    super.key,
    required this.next,
    required this.onPageChanged,
    required this.pageController,
  });

  final void Function() next;
  final PageController pageController;
  final void Function(int) onPageChanged;

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      padEnds: false,
      controller: pageController,
      itemCount: onboardingData.length,
      physics: const ClampingScrollPhysics(),
      scrollBehavior: const ScrollBehavior(),
      onPageChanged: (index) => onPageChanged(index),
      itemBuilder:
          (context, index) => CustomOnBoardingBody(
            next: next,
            title: onboardingData[index].title,
            imgPath: onboardingData[index].imgPath,
            description: onboardingData[index].subtitle,
          ),
    );
  }
}
