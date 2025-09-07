import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'home_screen.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState(){
   super.initState();
   Timer(const Duration(seconds:5),(){
     Navigator.pushAndRemoveUntil(context,
         MaterialPageRoute(
             builder:(context)=> Home()),
             (route) => false);
   }
   );
  }
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: screenHeight*0.1,
        backgroundColor:  Colors.white,
         centerTitle: true ,
           title: Text("Quran App",
            style: TextStyle(
              fontSize:screenWidth*0.1,
               color: const Color(0xFF672CBC),
               fontWeight: FontWeight.bold,
       ),
      ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("    Learn Quran and\nRecite once everyday",
          style: TextStyle(
            fontSize: screenWidth*0.05,
            color: const Color(0xFF8789A3),
          ),
          ),
          Padding(
            padding: EdgeInsets.only(
                top:screenHeight*0.05,
                left: screenHeight*0.03,
                bottom: screenHeight*0.08,
            ),
             child: Image.asset("assets/images/splash_image.png"),
          ),
        ],
      ),
    );
  }
}
