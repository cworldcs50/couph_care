import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../core/classes/adaptive_layout.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_img_constants.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/shared_widgets/custom_title_text.dart';
import '../../controller/gen_controllers/gen_controllers.dart';
import '../../core/shared_widgets/custom_description_text.dart';

class GenView extends GetView<GenController> {
  const GenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Image.asset(
          AppImgConstants.kLogo,
          width: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 100),
          height: AdaptiveLayout.getResponsiveFontSize(context, fontSize: 100),
        ),
        actions: [
          TextButton.icon(
            onPressed: controller.logout,
            icon: const Icon(Icons.logout, color: AppColors.grey),
            label: const Text(
              'Logout',
              style: TextStyle(color: AppColors.grey),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(
              height: AdaptiveLayout.getResponsiveFontSize(
                context,
                fontSize: 20,
              ),
            ),
            CustomTitle(
              title: "Ready to Analyze Your Cough?",
              textScaleFactor: 0.70,
            ),
            SizedBox(
              height: AdaptiveLayout.getResponsiveFontSize(
                context,
                fontSize: 10,
              ),
            ),
            CustomDescription(
              textScaleFactor: 0.67,
              description:
                  "Upload an audio file or record your cough for instant AI-powered analysis",
            ),
            SizedBox(
              height: AdaptiveLayout.getResponsiveFontSize(
                context,
                fontSize: 30,
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Obx(
                  () =>
                      controller.isProcessing.value
                          ? Padding(
                            padding: EdgeInsets.all(
                              AdaptiveLayout.getResponsiveFontSize(
                                context,
                                fontSize: 20.0,
                              ),
                            ),
                            child: CircularProgressIndicator(
                              color: AppColors.kPrimaryColor,
                            ),
                          )
                          : controller.label.isNotEmpty
                          ? Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: AdaptiveLayout.getResponsiveFontSize(
                                context,
                                fontSize: 20.0,
                              ),
                            ),
                            child: Container(
                              padding: EdgeInsets.all(
                                AdaptiveLayout.getResponsiveFontSize(
                                  context,
                                  fontSize: 16.0,
                                ),
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.kPrimaryColor.withValues(
                                  alpha: 0.1,
                                ),
                                borderRadius: BorderRadius.circular(
                                  AdaptiveLayout.getResponsiveFontSize(
                                    context,
                                    fontSize: 12.0,
                                  ),
                                ),
                                border: Border.all(
                                  color: AppColors.kPrimaryColor,
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    "Result: ${controller.label.value}",
                                    style: TextStyle(
                                      fontSize:
                                          AdaptiveLayout.getResponsiveFontSize(
                                            context,
                                            fontSize: 20,
                                          ),
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.kTitleColor,
                                    ),
                                  ),
                                  SizedBox(
                                    height:
                                        AdaptiveLayout.getResponsiveFontSize(
                                          context,
                                          fontSize: 8,
                                        ),
                                  ),
                                  Text(
                                    "Confidence: ${controller.confidence.value.toStringAsFixed(1)}%",
                                    style: TextStyle(
                                      fontSize:
                                          AdaptiveLayout.getResponsiveFontSize(
                                            context,
                                            fontSize: 16,
                                          ),
                                      color: AppColors.kDescriptionColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          : const SizedBox.shrink(),
                ),
                SizedBox(
                  height: AdaptiveLayout.getResponsiveFontSize(
                    context,
                    fontSize: 15,
                  ),
                ),
                Obx(
                  () => ElevatedButton.icon(
                    onPressed: controller.recordCough,
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          controller.isRecording.value
                              ? Colors.red
                              : AppColors.kPrimaryColor,
                      alignment: Alignment.center,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AdaptiveLayout.getResponsiveFontSize(
                            context,
                            fontSize: 5,
                          ),
                        ),
                        side: BorderSide(
                          color:
                              controller.isRecording.value
                                  ? Colors.red
                                  : AppColors.kPrimaryColor,
                        ),
                      ),
                      fixedSize: Size(
                        AdaptiveLayout.getResponsiveFontSize(
                          context,
                          fontSize: 260,
                        ),
                        AdaptiveLayout.getResponsiveFontSize(
                          context,
                          fontSize: 45,
                        ),
                      ),
                    ),
                    label: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          controller.isRecording.value
                              ? "Recording... ${controller.recordingSeconds.value}s"
                              : "Record Cough",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 15,
                            ),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    icon: Icon(
                      size: AdaptiveLayout.getResponsiveFontSize(
                        context,
                        fontSize: 20,
                      ),
                      color: Colors.white,
                      controller.isRecording.value
                          ? LucideIcons.square
                          : LucideIcons.mic,
                    ),
                  ),
                ),
                SizedBox(
                  height: AdaptiveLayout.getResponsiveFontSize(
                    context,
                    fontSize: 15,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: controller.uploadAudio,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0XFF1E3A8A),
                    alignment: Alignment.center,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AdaptiveLayout.getResponsiveFontSize(
                          context,
                          fontSize: 5,
                        ),
                      ),
                      side: const BorderSide(color: AppColors.kPrimaryColor),
                    ),
                    fixedSize: Size(
                      AdaptiveLayout.getResponsiveFontSize(
                        context,
                        fontSize: 260,
                      ),
                      AdaptiveLayout.getResponsiveFontSize(
                        context,
                        fontSize: 45,
                      ),
                    ),
                  ),
                  label: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "upload couph audio",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: AdaptiveLayout.getResponsiveFontSize(
                            context,
                            fontSize: 15,
                          ),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  icon: Icon(
                    size: AdaptiveLayout.getResponsiveFontSize(
                      context,
                      fontSize: 20,
                    ),
                    color: Colors.white,
                    LucideIcons.upload,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: AdaptiveLayout.getResponsiveFontSize(
                context,
                fontSize: 50,
              ),
            ),
            Material(
              elevation: 10,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AdaptiveLayout.getResponsiveFontSize(
                    context,
                    fontSize: 10.0,
                  ),
                  vertical: AdaptiveLayout.getResponsiveFontSize(
                    context,
                    fontSize: 10.0,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          LucideIcons.history,
                          color: Color(0XFFF59E0B),
                          size: AdaptiveLayout.getResponsiveFontSize(
                            context,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(
                          width: AdaptiveLayout.getResponsiveFontSize(
                            context,
                            fontSize: 10,
                          ),
                        ),
                        Text(
                          "Quick Tips",
                          style: TextStyle(
                            color: Color(0XFF1E3A8A),
                            fontWeight: FontWeight.bold,
                            fontSize: AdaptiveLayout.getResponsiveFontSize(
                              context,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "• Record in a quiet environment",
                      style: TextStyle(
                        color: Color(0XFF374151),
                        fontSize: AdaptiveLayout.getResponsiveFontSize(
                          context,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Text(
                      "• Cough naturally 2-3 times",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: Color(0XFF374151),
                        fontSize: AdaptiveLayout.getResponsiveFontSize(
                          context,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Text(
                      "• Hold phone about 6 inches away",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: Color(0XFF374151),
                        fontSize: AdaptiveLayout.getResponsiveFontSize(
                          context,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
