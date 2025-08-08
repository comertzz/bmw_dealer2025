class OnBoardingModel {
final String lottieURL;
final String title;
final String subtitle;

OnBoardingModel(this.lottieURL,this.title,this.subtitle);

}

List<OnBoardingModel> onboardintItems=[
    OnBoardingModel(
      'assets/animations/animation.json',
      'Start',
      "When you make a trip",
    ),
    OnBoardingModel(
      'assets/animations/animation2.json',
      'Continue',
      "You can trip all world",
    ),
    OnBoardingModel(
      'assets/animations/animation3.json',
      'Finish',
      "Welcome!",
    ),
];