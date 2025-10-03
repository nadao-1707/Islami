// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:islami/tabs/hadith_tab.dart';
import 'package:islami/tabs/quran_tab.dart';
import 'package:islami/tabs/radio_tab.dart';
import 'package:islami/tabs/tasbih_tab.dart';
import 'package:islami/tabs/time_tab.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "homeScreen";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  List<String> icons = ["quran", "hadith", "tasbih", "radio", "time"];
  List<Widget> tabs = [
    QuranTab(),
    HadithTab(),
    TasbihTab(),
    RadioTab(),
    TimeTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/${icons[currentIndex]}_bg.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          bottomNavigationBar: BottomNavigationBar(
            selectedItemColor: Color(0XFFFFFFFF),
            showUnselectedLabels: false,
            type: BottomNavigationBarType.fixed,
            currentIndex: currentIndex,
            backgroundColor: Color(0XFFE2BE7F),
            onTap: (value) {
              currentIndex = value;
              setState(() {});
            },
            items: [
              BottomNavigationBarItem(
                icon: bottomNavigationBarIcon(currentIndex, 0),
                label: "Quran",
              ),
              BottomNavigationBarItem(
                icon: bottomNavigationBarIcon(currentIndex, 1),
                label: "Hadith",
              ),
              BottomNavigationBarItem(
                icon: bottomNavigationBarIcon(currentIndex, 2),
                label: "Tasbih",
              ),
              BottomNavigationBarItem(
                icon: bottomNavigationBarIcon(currentIndex, 3),
                label: "Radio",
              ),
              BottomNavigationBarItem(
                icon: bottomNavigationBarIcon(currentIndex, 4),
                label: "Time",
              ),
            ],
          ),
          body: Column(
            children: [
              Image.asset("assets/images/header.png"),
              Expanded(child: tabs[currentIndex]),
            ],
          ),
        ),
      ),
    );
  }

  Widget bottomNavigationBarIcon(int currentIndex, int iconIndex) {
    if (currentIndex == iconIndex) {
      return Container(
        decoration: BoxDecoration(
          color: Color(0xFF202020).withOpacity(0.6),
          borderRadius: BorderRadius.circular(66),
        ),
        padding: EdgeInsets.symmetric(vertical: 6, horizontal: 20),
        child: Image.asset(
          "assets/icons/${icons[iconIndex]}.png",
          width: 28,
          height: 28,
          color: Colors.white,
        ),
      );
    } else {
      return Image(
        image: AssetImage("assets/icons/${icons[iconIndex]}.png"),
        width: 28,
        height: 28,
      );
    }
  }
}
