import 'dart:math';

import 'package:flutter/material.dart';

class TasbihTab extends StatefulWidget {
  const TasbihTab({super.key});

  @override
  State<TasbihTab> createState() => _TasbihTabState();
}

class _TasbihTabState extends State<TasbihTab> {
  List<String> tasbih = ["سبحان الله", "الحمد الله", "الله اكبر"];
  int current = 0;
  int count = 0;
  double rotationAngle = 0;
  rotateSebha() {
    rotationAngle += (2 * pi) / 33;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 16),
          alignment: AlignmentDirectional.center,
          child: Text(
            "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 36,
              fontFamily: 'Jana',
              color: Color(0xFFFFFFFF),
            ),
          ),
        ),
        InkWell(
          onTap: () {
            count++;
            if (current == 2 && count == 33) {
              current=0;
              count=0;
            } else if (count == 33) {
              count = 0;
              current++;
            }
            rotateSebha();
            setState(() {});
          },
          child: Stack(
            alignment: AlignmentDirectional(0, -0.3),
            children: [
              Transform.rotate(
                transformHitTests: false,
                angle: rotationAngle,
                child: Image.asset(
                  "assets/images/Sebha.png",
                  fit: BoxFit.contain,
                ),
              ),
              Column(
                children: [
                  SizedBox(height: 80),
                  Text(
                    tasbih[current],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 36,
                      fontFamily: 'Jana',
                      color: Color(0xFFFFFFFF),
                    ),
                  ),
                  Text(
                    count.toString(),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 36,
                      fontFamily: 'Jana',
                      color: Color(0xFFFFFFFF),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
