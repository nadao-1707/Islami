// ignore_for_file: deprecated_member_use, must_be_immutable

import 'package:flutter/material.dart';
import 'package:toggle_switch/toggle_switch.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  int? currentPlayingIndex;
  bool muted = false;
  int switchIndex = 0;

  List<String> radioReaders = [
    "Ibrahim Al-Akdar",
    "Al-Qaria Yassen",
    "Ahmed Al-trabulsi",
    "Addokali Mohammad Alalim",
  ];

  List<String> reciters = [
    "Ibrahim Al-Akdar",
    "Akram Alalaqmi",
    "Majed Al-Enezi",
    "Malik shaibat Alhamed",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ToggleSwitch(
            animate: true,
            animationDuration: 300,
            minHeight: 40,
            minWidth: (MediaQuery.of(context).size.width) - 32 / 2,
            cornerRadius: 12.0,
            activeBgColors: [
              [Color(0xffE2BE7F)],
              [Color(0xffE2BE7F)],
            ],
            activeFgColor: Color(0xff202020),
            inactiveBgColor: Color(0xff202020).withOpacity(0.7),
            inactiveFgColor: Colors.white,
            initialLabelIndex: switchIndex,
            totalSwitches: 2,
            labels: ['Radio', 'Reciters'],
            radiusStyle: true,
            onToggle: (index) {
              switchIndex = index!;
              currentPlayingIndex = null;
              setState(() {});
            },
          ),
          SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: 4,
              itemBuilder: (context, index) {
                return Container(
                  alignment: AlignmentDirectional.bottomCenter,
                  margin: EdgeInsets.only(bottom: 8),
                  height: 132,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Color(0xffE2BE7F),
                    image: DecorationImage(
                      alignment: Alignment.bottomCenter,
                      image:
                          currentPlayingIndex == index
                              ? AssetImage("assets/images/sound_bg.png")
                              : AssetImage("assets/images/container_bg.png"),
                      fit:
                          currentPlayingIndex == index
                              ? BoxFit.fitWidth
                              : BoxFit.cover,
                    ),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Text(
                          switchIndex == 0
                              ? "Radio ${radioReaders[index]}"
                              : reciters[index],
                          style: TextStyle(
                            fontFamily: 'Jana',
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            onPressed: () {
                              currentPlayingIndex == index
                                  ? currentPlayingIndex = null
                                  : currentPlayingIndex = index;
                              setState(() {});
                            },
                            icon: Icon(
                              currentPlayingIndex == index
                                  ? Icons.pause_rounded
                                  : Icons.play_arrow_rounded,
                              color: Color(0xff202020),
                              size: 50,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              currentPlayingIndex == index && muted == false
                                  ? muted = true
                                  : muted = false;
                              setState(() {});
                            },
                            icon: Icon(
                              currentPlayingIndex == index && muted == true
                                  ? Icons.volume_mute_rounded
                                  : Icons.volume_up,
                              color: Color(0xff202020),
                              size: 40,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
