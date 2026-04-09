import 'custom_on_boarding_image.dart';
import 'package:flutter/material.dart';
import '../../../core/classes/adaptive_layout.dart';
import '../../../core/shared_widgets/custom_title_text.dart';
import '../../../core/shared_widgets/custom_description_text.dart';

class CustomOnBoardingBody extends StatelessWidget {
  const CustomOnBoardingBody({
    required this.title,
    required this.description,
    required this.next,
    required this.imgPath,
    super.key,
  });

  final void Function() next;
  final String title, description, imgPath;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomOnBoardingImage(imgPath: imgPath),
        SizedBox(
          height: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 25),
        ),
        CustomTitle(title: title, textScaleFactor: 1.0),
        SizedBox(
          height: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 12),
        ),
        CustomDescription(description: description, textScaleFactor: 0.85),
      ],
    );
  }
}
