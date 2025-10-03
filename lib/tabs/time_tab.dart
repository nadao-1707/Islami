// ignore_for_file: must_be_immutable, deprecated_member_use

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:islami/models/azkar_model.dart';
import 'package:islami/models/prayer_model.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:adhan_dart/adhan_dart.dart';

class TimeTab extends StatefulWidget {
  const TimeTab({super.key});

  @override
  State<TimeTab> createState() => _TimeTabState();
}

class _TimeTabState extends State<TimeTab> {
  bool muted = false;

  List<Azkar> azkar = [
    Azkar(name: "Evening", image: "evening_azkar"),
    Azkar(name: "Morning", image: "morning_azkar"),
    Azkar(name: "Waking", image: "waking_azkar"),
    Azkar(name: "Sleeping", image: "sleeping_azkar"),
  ];

  List<PrayerModel> prayers = [];

  @override
  void initState() {
    super.initState();
    adhanTimes();
  }

  String _getMonthAbbreviation(int month) {
    const months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    return months[month - 1];
  }

  String _getDayName(DateTime dt) {
    const days = [
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday",
    ];
    return days[dt.weekday - 1];
  }

  String _formatTime(DateTime dt) {
    int hour = dt.hour > 12 ? dt.hour - 12 : dt.hour;
    hour = hour == 0 ? 12 : hour;
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String _formatMeridiem(DateTime dt) {
    return dt.hour >= 12 ? 'PM' : 'AM';
  }

  String _formatDuration(Duration? duration) {
    if (duration == null) return "--:--";
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    return "${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}";
  }

  Duration? timeUntilNext;
  String? nextPrayerName;

  void adhanTimes() {
    tz.initializeTimeZones();
    final location = tz.getLocation('Africa/Cairo');
    final now = tz.TZDateTime.from(DateTime.now(), location);

    final coordinates = Coordinates(30.0444, 31.2357); // Cairo
    final params = CalculationMethod.egyptian();
    params.madhab = Madhab.hanafi;

    final prayerTimes = PrayerTimes(
      coordinates: coordinates,
      date: now,
      calculationParameters: params,
      precision: true,
    );

    // List of prayers with their real DateTimes
    final List<Map<String, dynamic>> allPrayerTimes = [
      {"name": "Fajr", "time": prayerTimes.fajr!},
      {"name": "Sunrise", "time": prayerTimes.sunrise!},
      {"name": "Dhuhr", "time": prayerTimes.dhuhr!},
      {"name": "Asr", "time": prayerTimes.asr!},
      {"name": "Maghrib", "time": prayerTimes.maghrib!},
      {"name": "Isha", "time": prayerTimes.isha!},
    ];

    // Find next prayer
    int nextIndex = allPrayerTimes.indexWhere(
      (p) => tz.TZDateTime.from(p["time"], location).isAfter(now),
    );

    if (nextIndex == -1) nextIndex = 0;

    // Set the next prayer name and countdown
    final nextPrayer = allPrayerTimes[nextIndex];
    final nextPrayerDateTime = tz.TZDateTime.from(nextPrayer["time"], location);
    nextPrayerName = nextPrayer["name"];
    timeUntilNext = nextPrayerDateTime.difference(now);

    // Reorder the list
    final reordered = [
      ...allPrayerTimes.sublist(nextIndex),
      ...allPrayerTimes.sublist(0, nextIndex),
    ];

    prayers =
        reordered.map((p) {
          final dt = tz.TZDateTime.from(p["time"], location);
          return PrayerModel(
            name: p["name"],
            time: _formatTime(dt),
            meridiem: _formatMeridiem(dt),
          );
        }).toList();
  }

  final DateTime now = DateTime.now();
  final today = HijriCalendar.now();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 300,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/time_container_bg.png"),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(40),
              color: Color(0xff856B3F),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 26),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "${now.day.toString().padLeft(2, '0')} ${_getMonthAbbreviation(now.month)},",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              fontFamily: 'Jana',
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "${now.year}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              fontFamily: 'Jana',
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            "Pray Time",
                            style: TextStyle(
                              fontFamily: 'Jana',
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff202020).withOpacity(0.7),
                            ),
                          ),
                          Text(
                            _getDayName(now),
                            style: TextStyle(
                              fontFamily: 'Jana',
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff202020).withOpacity(0.9),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "${today.hDay.toString().padLeft(2, '0')} ${today.getShortMonthName()},",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              fontFamily: 'Jana',
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "${today.hYear}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              fontFamily: 'Jana',
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                CarouselSlider(
                  options: CarouselOptions(
                    height: 128,
                    enlargeCenterPage: true,
                    viewportFraction: 0.3,
                    disableCenter: true,
                    enableInfiniteScroll: true,
                  ),
                  items:
                      prayers.map((prayer) {
                        return Builder(
                          builder: (BuildContext context) {
                            return Container(
                              width: 104,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.amber,
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xff202020),
                                    Color(0xffB19768),
                                  ],
                                  begin: AlignmentDirectional.topStart,
                                  end: AlignmentDirectional.bottomEnd,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    prayer.name,
                                    style: TextStyle(
                                      fontFamily: 'Jana',
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    prayer.time,
                                    style: TextStyle(
                                      fontFamily: 'Jana',
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    prayer.meridiem,
                                    style: TextStyle(
                                      fontFamily: 'Jana',
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      }).toList(),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Spacer(flex: 5),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "Next Pray ",
                            style: TextStyle(
                              fontFamily: 'Jana',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff202020).withOpacity(0.75),
                            ),
                          ),
                          TextSpan(
                            text: "- ${_formatDuration(timeUntilNext)}",
                            style: TextStyle(
                              fontFamily: 'Jana',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff202020),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Spacer(),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: IconButton(
                        icon: Icon(
                          muted == false
                              ? Icons.volume_up_rounded
                              : Icons.volume_off_rounded,
                        ),
                        color: Colors.black,
                        onPressed: () {
                          muted == false ? muted = true : muted = false;
                          setState(() {
                            
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Text(
              "Azkar",
              style: TextStyle(
                fontSize: 16,
                fontFamily: 'Jana',
                color: Color(0xffFEFFE8),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              itemCount: 4,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 20,
                childAspectRatio: 2 / 3,
              ),
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.only(bottom: 8),
                  height: 260,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffE2BE7F), width: 2),
                    borderRadius: BorderRadius.circular(20),
                    color: Color(0xff202020),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: Image.asset(
                          "assets/images/${azkar[index].image}.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                      Text(
                        "${azkar[index].name} Azkar",
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'Jana',
                          color: Color(0xffFEFFE8),
                          fontWeight: FontWeight.bold,
                        ),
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
