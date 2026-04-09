import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../core/classes/adaptive_layout.dart';

class CustomOnBoardingImage extends StatelessWidget {
  const CustomOnBoardingImage({required this.imgPath, super.key});

  final String imgPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(
          AdaptiveLayout.getResponsiveFontSize(context, fontSize: 30),
        ),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 10),
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: AdaptiveLayout.getResponsiveFontSize(
              context,
              fontSize: 30,
            ),
          ),
        ],
      ),
      width: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 250),
      height: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 250),
      child: SvgPicture.asset(
        imgPath,
        fit: BoxFit.cover,
        width: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 250),
        height: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 250),
      ),
    );
  }
}
