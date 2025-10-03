// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:islami/preference.dart';
import 'package:islami/screens/home_screen.dart';
import 'package:islami/screens/on_boarding_page.dart';
import 'package:islami/screens/soura_details_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();  
  await Preference.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  bool start = Preference.read<bool>("first") ?? false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
        OnBoardingPage.routeName: (context) => OnBoardingPage(),
        SouraDetailsScreen.routeName: (context) => SouraDetailsScreen(),
      },
      initialRoute: start ? HomeScreen.routeName : OnBoardingPage.routeName,
    );
  }
}
