// ignore_for_file: unnecessary_import

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami/screens/home_screen.dart';
import 'package:islami/preference.dart';

class OnBoardingPage extends StatefulWidget {
  static const String routeName = "onBoardingPage";
  const OnBoardingPage({super.key});

  @override
  OnBoardingPageState createState() => OnBoardingPageState();
}

class OnBoardingPageState extends State<OnBoardingPage> {

  @override
  void initState() {
    super.initState();
    Preference.write("first", true);
  }

  final introKey = GlobalKey<IntroductionScreenState>();

  Widget _buildImage(String assetName, [double width = 350]) {
    return Image.asset('assets/images/$assetName', width: width);
  }

  static const TextStyle bodyStyle = TextStyle(
    fontSize: 20.0,
    fontWeight: FontWeight.bold,
    color: Color(0xffFFD482),
    fontFamily: 'Jana',
  );

  static const TextStyle indicatorStyle = TextStyle(
    color: Color(0xffFFD482),
    fontWeight: FontWeight.bold,
    fontSize: 16,
    fontFamily: 'Jana',
  );

  static const pageDecoration = PageDecoration(
    titleTextStyle: TextStyle(
      fontSize: 24.0,
      fontWeight: FontWeight.bold,
      color: Color(0xffFFD482),
      fontFamily: 'Jana',
    ),
    bodyTextStyle: bodyStyle,
    bodyPadding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
    pageColor: Color(0XFF202020),
    imagePadding: EdgeInsets.zero,
    imageFlex: 5,
  );

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: Color(0XFF202020),
      globalHeader: Align(
        alignment: Alignment.center,
        child: SafeArea(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                child: _buildImage('header.png', 300),
              ),
            ],
          ),
        ),
      ),
      pages: [
        PageViewModel(
          title: "Welcome To Islmi App",
          image: _buildImage('onboarding1.png'),
          body: "",
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Welcome To Islmi App",
          body: "We Are Very Excited To Have You In Our Community",
          image: _buildImage('onboarding2.png'),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Reading the Quran",
          body: "Read, and your Lord is the Most Generous",
          image: _buildImage('onboarding3.png'),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Bearish",
          body: "Praise the name of your Lord, the Most High",
          image: _buildImage('onboarding4.png'),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Holy Quran Radio",
          body:
              "You can listen to the Holy Quran Radio through the application for free and easily",
          image: _buildImage('onboarding5.png'),
          decoration: pageDecoration,
        ),
      ],
      onDone: () {
        Navigator.pushNamed(context, HomeScreen.routeName);
      },
      onSkip: () {},
      showSkipButton: true,
      skipOrBackFlex: 0,
      nextFlex: 0,
      showBackButton: true,
      skip: Text(""),
      back: Text("Back", style: indicatorStyle),
      next: Text("Next", style: indicatorStyle),
      done: Text('Finish', style: indicatorStyle),
      curve: Curves.fastLinearToSlowEaseIn,
      controlsMargin: const EdgeInsets.all(16),
      controlsPadding:
          kIsWeb
              ? const EdgeInsets.all(12.0)
              : const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 4.0),
      dotsDecorator: const DotsDecorator(
        activeColor: Color(0xffFFD482),
        size: Size(7, 7),
        color: Color(0xFF707070),
        activeSize: Size(18, 7),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),
      dotsContainerDecorator: const ShapeDecoration(
        color: Color(0xFF202020),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
      ),
    );
  }
}
