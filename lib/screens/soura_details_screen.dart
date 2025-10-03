import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/models/soura_model.dart';

class SouraDetailsScreen extends StatefulWidget {
  static const String routeName = "soura_details";
  const SouraDetailsScreen({super.key});

  @override
  State<SouraDetailsScreen> createState() => _SouraDetailsScreenState();
}

class _SouraDetailsScreenState extends State<SouraDetailsScreen> {
  late Soura soura;
  late String content="";

  readSoura(int souraNumber) async{
    String soura=await rootBundle.loadString("assets/suras/$souraNumber.txt");
    content=soura;
    setState(() {
      
    });
  }

  @override
  Widget build(BuildContext context) {
    soura=ModalRoute.of(context)!.settings.arguments as Soura;
    readSoura(soura.number);
    return Scaffold(
      backgroundColor: Color(0xff202020),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_rounded),
          color: Color(0xffE2BE7F),
        ),
        backgroundColor: Color(0xff202020),
        centerTitle: true,
        title: Text(
          soura.nameEn,
          style: TextStyle(
            fontFamily: 'Jana',
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Color(0xffE2BE7F),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/soura_bg.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 8.0),
                child: Text(
                  soura.nameAr,
                  style: TextStyle(
                    fontFamily: 'Jana',
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    color: Color(0xffE2BE7F),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 42),
                child: Text(
                  textAlign: TextAlign.center,
                  content,
                  style: TextStyle(
                    height: 2.5,
                    fontFamily: 'Jana',
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Color(0xffE2BE7F),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
