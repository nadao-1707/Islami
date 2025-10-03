// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:islami/models/soura_model.dart';
import 'package:islami/preference.dart';
import 'package:islami/screens/soura_details_screen.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<Soura> allSouras = [
    Soura(nameAr: 'الفاتحة', nameEn: 'Al-Fatiha', verses: 7, number: 1),
    Soura(nameAr: 'البقرة', nameEn: 'Al-Baqarah', verses: 286, number: 2),
    Soura(nameAr: 'آل عمران', nameEn: 'Aal-E-Imran', verses: 200, number: 3),
    Soura(nameAr: 'النساء', nameEn: 'An-Nisa', verses: 176, number: 4),
    Soura(nameAr: 'المائدة', nameEn: 'Al-Ma\'idah', verses: 120, number: 5),
    Soura(nameAr: 'الأنعام', nameEn: 'Al-An\'am', verses: 165, number: 6),
    Soura(nameAr: 'الأعراف', nameEn: 'Al-A\'raf', verses: 206, number: 7),
    Soura(nameAr: 'الأنفال', nameEn: 'Al-Anfal', verses: 75, number: 8),
    Soura(nameAr: 'التوبة', nameEn: 'At-Tawbah', verses: 129, number: 9),
    Soura(nameAr: 'يونس', nameEn: 'Yunus', verses: 109, number: 10),
    Soura(nameAr: 'هود', nameEn: 'Hud', verses: 123, number: 11),
    Soura(nameAr: 'يوسف', nameEn: 'Yusuf', verses: 111, number: 12),
    Soura(nameAr: 'الرعد', nameEn: 'Ar-Ra\'d', verses: 43, number: 13),
    Soura(nameAr: 'إبراهيم', nameEn: 'Ibrahim', verses: 52, number: 14),
    Soura(nameAr: 'الحجر', nameEn: 'Al-Hijr', verses: 99, number: 15),
    Soura(nameAr: 'النحل', nameEn: 'An-Nahl', verses: 128, number: 16),
    Soura(nameAr: 'الإسراء', nameEn: 'Al-Isra', verses: 111, number: 17),
    Soura(nameAr: 'الكهف', nameEn: 'Al-Kahf', verses: 110, number: 18),
    Soura(nameAr: 'مريم', nameEn: 'Maryam', verses: 98, number: 19),
    Soura(nameAr: 'طه', nameEn: 'Ta-Ha', verses: 135, number: 20),
    Soura(nameAr: 'الأنبياء', nameEn: 'Al-Anbiya', verses: 112, number: 21),
    Soura(nameAr: 'الحج', nameEn: 'Al-Hajj', verses: 78, number: 22),
    Soura(nameAr: 'المؤمنون', nameEn: 'Al-Mu\'minun', verses: 118, number: 23),
    Soura(nameAr: 'النور', nameEn: 'An-Nur', verses: 64, number: 24),
    Soura(nameAr: 'الفرقان', nameEn: 'Al-Furqan', verses: 77, number: 25),
    Soura(nameAr: 'الشعراء', nameEn: 'Ash-Shu\'ara', verses: 227, number: 26),
    Soura(nameAr: 'النمل', nameEn: 'An-Naml', verses: 93, number: 27),
    Soura(nameAr: 'القصص', nameEn: 'Al-Qasas', verses: 88, number: 28),
    Soura(nameAr: 'العنكبوت', nameEn: 'Al-Ankabut', verses: 69, number: 29),
    Soura(nameAr: 'الروم', nameEn: 'Ar-Rum', verses: 60, number: 30),
    Soura(nameAr: 'لقمان', nameEn: 'Luqman', verses: 34, number: 31),
    Soura(nameAr: 'السجدة', nameEn: 'As-Sajda', verses: 30, number: 32),
    Soura(nameAr: 'الأحزاب', nameEn: 'Al-Ahzab', verses: 73, number: 33),
    Soura(nameAr: 'سبأ', nameEn: 'Saba', verses: 54, number: 34),
    Soura(nameAr: 'فاطر', nameEn: 'Fatir', verses: 45, number: 35),
    Soura(nameAr: 'يس', nameEn: 'Ya-Sin', verses: 83, number: 36),
    Soura(nameAr: 'الصافات', nameEn: 'As-Saffat', verses: 182, number: 37),
    Soura(nameAr: 'ص', nameEn: 'Sad', verses: 88, number: 38),
    Soura(nameAr: 'الزمر', nameEn: 'Az-Zumar', verses: 75, number: 39),
    Soura(nameAr: 'غافر', nameEn: 'Ghafir', verses: 85, number: 40),
    Soura(nameAr: 'فصلت', nameEn: 'Fussilat', verses: 54, number: 41),
    Soura(nameAr: 'الشورى', nameEn: 'Ash-Shura', verses: 53, number: 42),
    Soura(nameAr: 'الزخرف', nameEn: 'Az-Zukhruf', verses: 89, number: 43),
    Soura(nameAr: 'الدخان', nameEn: 'Ad-Dukhan', verses: 59, number: 44),
    Soura(nameAr: 'الجاثية', nameEn: 'Al-Jathiya', verses: 37, number: 45),
    Soura(nameAr: 'الأحقاف', nameEn: 'Al-Ahqaf', verses: 35, number: 46),
    Soura(nameAr: 'محمد', nameEn: 'Muhammad', verses: 38, number: 47),
    Soura(nameAr: 'الفتح', nameEn: 'Al-Fath', verses: 29, number: 48),
    Soura(nameAr: 'الحجرات', nameEn: 'Al-Hujurat', verses: 18, number: 49),
    Soura(nameAr: 'ق', nameEn: 'Qaf', verses: 45, number: 50),
    Soura(nameAr: 'الذاريات', nameEn: 'Adh-Dhariyat', verses: 60, number: 51),
    Soura(nameAr: 'الطور', nameEn: 'At-Tur', verses: 49, number: 52),
    Soura(nameAr: 'النجم', nameEn: 'An-Najm', verses: 62, number: 53),
    Soura(nameAr: 'القمر', nameEn: 'Al-Qamar', verses: 55, number: 54),
    Soura(nameAr: 'الرحمن', nameEn: 'Ar-Rahman', verses: 78, number: 55),
    Soura(nameAr: 'الواقعة', nameEn: 'Al-Waqi\'a', verses: 96, number: 56),
    Soura(nameAr: 'الحديد', nameEn: 'Al-Hadid', verses: 29, number: 57),
    Soura(nameAr: 'المجادلة', nameEn: 'Al-Mujadila', verses: 22, number: 58),
    Soura(nameAr: 'الحشر', nameEn: 'Al-Hashr', verses: 24, number: 59),
    Soura(nameAr: 'الممتحنة', nameEn: 'Al-Mumtahina', verses: 13, number: 60),
    Soura(nameAr: 'الصف', nameEn: 'As-Saff', verses: 14, number: 61),
    Soura(nameAr: 'الجمعة', nameEn: 'Al-Jumu\'a', verses: 11, number: 62),
    Soura(nameAr: 'المنافقون', nameEn: 'Al-Munafiqun', verses: 11, number: 63),
    Soura(nameAr: 'التغابن', nameEn: 'At-Taghabun', verses: 18, number: 64),
    Soura(nameAr: 'الطلاق', nameEn: 'At-Talaq', verses: 12, number: 65),
    Soura(nameAr: 'التحريم', nameEn: 'At-Tahrim', verses: 12, number: 66),
    Soura(nameAr: 'الملك', nameEn: 'Al-Mulk', verses: 30, number: 67),
    Soura(nameAr: 'القلم', nameEn: 'Al-Qalam', verses: 52, number: 68),
    Soura(nameAr: 'الحاقة', nameEn: 'Al-Haqqah', verses: 52, number: 69),
    Soura(nameAr: 'المعارج', nameEn: 'Al-Ma\'arij', verses: 44, number: 70),
    Soura(nameAr: 'نوح', nameEn: 'Nuh', verses: 28, number: 71),
    Soura(nameAr: 'الجن', nameEn: 'Al-Jinn', verses: 28, number: 72),
    Soura(nameAr: 'المزمل', nameEn: 'Al-Muzzammil', verses: 20, number: 73),
    Soura(nameAr: 'المدثر', nameEn: 'Al-Muddaththir', verses: 56, number: 74),
    Soura(nameAr: 'القيامة', nameEn: 'Al-Qiyamah', verses: 40, number: 75),
    Soura(nameAr: 'الإنسان', nameEn: 'Al-Insan', verses: 31, number: 76),
    Soura(nameAr: 'المرسلات', nameEn: 'Al-Mursalat', verses: 50, number: 77),
    Soura(nameAr: 'النبأ', nameEn: 'An-Naba', verses: 40, number: 78),
    Soura(nameAr: 'النازعات', nameEn: 'An-Nazi\'at', verses: 46, number: 79),
    Soura(nameAr: 'عبس', nameEn: 'Abasa', verses: 42, number: 80),
    Soura(nameAr: 'التكوير', nameEn: 'At-Takwir', verses: 29, number: 81),
    Soura(nameAr: 'الانفطار', nameEn: 'Al-Infitar', verses: 19, number: 82),
    Soura(nameAr: 'المطففين', nameEn: 'Al-Mutaffifin', verses: 36, number: 83),
    Soura(nameAr: 'الانشقاق', nameEn: 'Al-Inshiqaq', verses: 25, number: 84),
    Soura(nameAr: 'البروج', nameEn: 'Al-Buruj', verses: 22, number: 85),
    Soura(nameAr: 'الطارق', nameEn: 'At-Tariq', verses: 17, number: 86),
    Soura(nameAr: 'الأعلى', nameEn: 'Al-A\'la', verses: 19, number: 87),
    Soura(nameAr: 'الغاشية', nameEn: 'Al-Ghashiyah', verses: 26, number: 88),
    Soura(nameAr: 'الفجر', nameEn: 'Al-Fajr', verses: 30, number: 89),
    Soura(nameAr: 'البلد', nameEn: 'Al-Balad', verses: 20, number: 90),
    Soura(nameAr: 'الشمس', nameEn: 'Ash-Shams', verses: 15, number: 91),
    Soura(nameAr: 'الليل', nameEn: 'Al-Lail', verses: 21, number: 92),
    Soura(nameAr: 'الضحى', nameEn: 'Ad-Duhaa', verses: 11, number: 93),
    Soura(nameAr: 'الشرح', nameEn: 'Ash-Sharh', verses: 8, number: 94),
    Soura(nameAr: 'التين', nameEn: 'At-Tin', verses: 8, number: 95),
    Soura(nameAr: 'العلق', nameEn: 'Al-\'Alaq', verses: 19, number: 96),
    Soura(nameAr: 'القدر', nameEn: 'Al-Qadr', verses: 5, number: 97),
    Soura(nameAr: 'البينة', nameEn: 'Al-Bayyina', verses: 8, number: 98),
    Soura(nameAr: 'الزلزلة', nameEn: 'Az-Zalzalah', verses: 8, number: 99),
    Soura(nameAr: 'العاديات', nameEn: 'Al-\'Adiyat', verses: 11, number: 100),
    Soura(nameAr: 'القارعة', nameEn: 'Al-Qari\'ah', verses: 11, number: 101),
    Soura(nameAr: 'التكاثر', nameEn: 'At-Takathur', verses: 8, number: 102),
    Soura(nameAr: 'العصر', nameEn: 'Al-Asr', verses: 3, number: 103),
    Soura(nameAr: 'الهمزة', nameEn: 'Al-Humazah', verses: 9, number: 104),
    Soura(nameAr: 'الفيل', nameEn: 'Al-Fil', verses: 5, number: 105),
    Soura(nameAr: 'قريش', nameEn: 'Quraish', verses: 4, number: 106),
    Soura(nameAr: 'الماعون', nameEn: 'Al-Ma\'un', verses: 7, number: 107),
    Soura(nameAr: 'الكوثر', nameEn: 'Al-Kawthar', verses: 3, number: 108),
    Soura(nameAr: 'الكافرون', nameEn: 'Al-Kafirun', verses: 6, number: 109),
    Soura(nameAr: 'النصر', nameEn: 'An-Nasr', verses: 3, number: 110),
    Soura(nameAr: 'المسد', nameEn: 'Al-Masad', verses: 5, number: 111),
    Soura(nameAr: 'الإخلاص', nameEn: 'Al-Ikhlas', verses: 4, number: 112),
    Soura(nameAr: 'الفلق', nameEn: 'Al-Falaq', verses: 5, number: 113),
    Soura(nameAr: 'الناس', nameEn: 'An-Nas', verses: 6, number: 114),
  ];
  TextEditingController searchController = TextEditingController();
  List<Soura> filetered = [];

  @override
  void initState() {
    super.initState();
    filetered = allSouras;

    searchController.addListener(() {
      filterSouras();
    });
  }

  filterSouras() {
    String query = searchController.text.toLowerCase();
    filetered =
        allSouras.where((soura) {
          return soura.nameEn.toLowerCase().contains(query) ||
              soura.nameAr.contains(query);
        }).toList();
    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
    searchController.dispose();
  }

  TextStyle textStyle(double fontSize) {
    return TextStyle(
      color: Color(0xffFEFFE8),
      fontFamily: 'Jana',
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
    );
  }

  @override
  Widget build(BuildContext context) {
  List<String> mostRecent = Preference.read<List<String>>("recentSuras") ?? [];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: searchController,
            cursorColor: Color(0xffFEFFE8),
            style: textStyle(16),
            decoration: InputDecoration(
              filled: true,
              fillColor: Color(0xff202020).withOpacity(0.7),
              prefixIcon: Image.asset("assets/icons/quran_field_ic.png"),
              hintText: "Sura Name",
              hintStyle: textStyle(16),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFE2BE7F), width: 1),
                borderRadius: BorderRadius.circular(10),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFE2BE7F), width: 1),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFE2BE7F), width: 1),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          if (mostRecent.isNotEmpty && searchController.text == '') ...[
            Padding(
              padding: EdgeInsets.only(top: 20, bottom: 10),
              child: Text("Most Recently", style: textStyle(16)),
            ),
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.all(4),
                    width: 284,
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Color(0xFFE2BE7F),

                      image: DecorationImage(
                        image: AssetImage("assets/images/read_quran.png"),
                        alignment: Alignment.centerRight,
                        scale: 1.1,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 4,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  allSouras[int.parse(mostRecent[index])]
                                      .nameEn,
                                  style: TextStyle(
                                    fontFamily: 'Jana',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                                Text(
                                  allSouras[int.parse(mostRecent[index])]
                                      .nameAr,
                                  style: TextStyle(
                                    fontFamily: 'Jana',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  "${allSouras[int.parse(mostRecent[index])].verses} verse",
                                  style: TextStyle(
                                    fontFamily: 'Jana',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                itemCount: mostRecent.length,
              ),
            ),
          ],
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Text("Suras List", style: textStyle(16)),
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 4,
                      ),
                      child: InkWell(
                        onTap: () async {
                          List<String> recentSuras =
                              Preference.read("recentSuras") ?? [];
                          int counter = 0;
                          for (int i = 0; i < recentSuras.length; i++) {
                            if (int.parse(recentSuras[i]) != index) {
                              counter++;
                            }
                          }
                          if (recentSuras.length == counter) {
                            recentSuras.insert(0, index.toString());
                          }
                          await Preference.write("recentSuras", recentSuras);
                          Navigator.pushNamed(  
                            context,
                            SouraDetailsScreen.routeName,
                            arguments: filetered[index],
                          );
                          setState(() {});
                        },
                        child: Row(
                          children: [
                            Stack(
                              alignment: AlignmentDirectional.center,
                              children: [
                                Image.asset("assets/icons/sura_num_ic.png"),
                                Text(
                                  filetered[index].number.toString(),
                                  style: textStyle(20),
                                ),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    filetered[index].nameEn,
                                    style: textStyle(20),
                                  ),
                                  Text(
                                    "${filetered[index].verses.toString()} verses",
                                    style: textStyle(14),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            Text(filetered[index].nameAr, style: textStyle(20)),
                          ],
                        ),
                      ),
                    ),
                    Divider(
                      thickness: 1,
                      color: Colors.white,
                      indent: 50,
                      endIndent: 50,
                    ),
                  ],
                );
              },
              itemCount: filetered.length,
            ),
          ),
        ],
      ),
    );
  }
}
