import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/cache_helper.dart';

import 'screens/home/home_screen.dart';

class IntroductionScreens extends StatelessWidget {
  static const String routeName = "introductionScreen";
  IntroductionScreens({super.key});

  var listPagesViewModel = [
    PageViewModel(
      titleWidget: Text("Welcome To Islmi App", style: AppStyles.titleStyle),
      body: "",
      image: Image.asset("assets/images/intro1.png"),
    ),
    PageViewModel(
      titleWidget: Text("Welcome To Islami", style: AppStyles.titleStyle),
      bodyWidget: Text(
        "We Are Very Excited To Have You In Our Community",
        textAlign: TextAlign.center,
        style: AppStyles.bodyStyle,
      ),
      image: Image.asset("assets/images/intro2.png"),
    ),
    PageViewModel(
      titleWidget: Text("Reading the Quran", style: AppStyles.titleStyle),
      bodyWidget: Text(
        "Read, and your Lord is the Most Generous",
        textAlign: TextAlign.center,
        style: AppStyles.bodyStyle,
      ),
      image: Image.asset("assets/images/intro3.png"),
    ),
    PageViewModel(
      titleWidget: Text("Bearish", style: AppStyles.titleStyle),
      bodyWidget: Text(
        "Praise the name of your Lord, the Most High",
        textAlign: TextAlign.center,
        style: AppStyles.bodyStyle,
      ),
      image: Image.asset("assets/images/intro4.png"),
    ),
    PageViewModel(
      titleWidget: Text("Holy Quran Radio", style: AppStyles.titleStyle),
      bodyWidget: Text(
        "You can listen to the Holy Quran Radio through the application for free and easily",
        textAlign: TextAlign.center,
        style: AppStyles.bodyStyle,
      ),
      image: Image.asset("assets/images/intro5.png"),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalBackgroundColor: Color(0xFF202020),
      pages: listPagesViewModel,
      showNextButton: false,
      bodyPadding: EdgeInsets.only(top: 228),
      globalHeader: Image.asset("assets/images/mosque.png"),
      showSkipButton: true,
      skip: Text("Skip", style: AppStyles.bodyStyle),
      showBackButton: true,
      back: Icon(Icons.arrow_back_ios, color: AppColors.primary, size: 24),
      done: Text("Done", style: AppStyles.bodyStyle),
      dotsDecorator: DotsDecorator(
        color: AppColors.dotsColor,
        activeColor: AppColors.primary,
        activeSize: Size(18, 10),
        activeShape: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
      ),
      onDone: () async {
       await CacheHelper.saveBool(true);
        Navigator.pushNamed(context, HomeScreen.routeName);
      },
      onSkip: () async {
       await CacheHelper.saveBool(true);
        Navigator.pushNamed(context, HomeScreen.routeName);
      },
    );
  }
}
