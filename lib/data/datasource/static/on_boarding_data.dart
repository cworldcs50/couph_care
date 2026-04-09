import '../../models/on_boarding_data_model.dart';
import '../../../core/constants/app_img_constants.dart';

const List<OnBoardingDataModel> onboardingData = [
  OnBoardingDataModel(
    imgPath: AppImgConstants.kOnboardingImg1,
    title: "Understand Your Cough with AI",
    subtitle:
        "Advanced AI technology analyzes your cough audio to provide preliminary health insights in seconds.",
  ),
  OnBoardingDataModel(
    imgPath: AppImgConstants.kOnboardingImg2,
    title: "Record or Upload Your Cough",
    subtitle:
        "Simply record your cough or upload an existing audio file. Our AI will analyze it instantly.",
  ),
  OnBoardingDataModel(
    imgPath: AppImgConstants.kOnboardingImg3,
    title: "Get Instant Insights",
    subtitle:
        "Receive AI-powered analysis showing possible health conditions based on your cough patterns.",
  ),
];
