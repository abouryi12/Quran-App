import 'package:flutter/material.dart';
import '../model/content_model.dart';
import 'package:google_fonts/google_fonts.dart';


class Content extends StatelessWidget {
  ModelContent modelContent;
   Content({super.key, required this.modelContent});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: screenHeight*0.1,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Text(modelContent.appText,
              style: TextStyle(
                fontSize:screenWidth*0.06,
                color: Color(0xFF672CBC),
                fontWeight: FontWeight.bold,
              ),

            ),
            SizedBox(width: screenWidth*0.43),
            Icon(Icons.search,
              color: Color(0xFF8789A3),
              size: screenWidth*0.07
            ),
          ],
      ),
      ),
      body: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Image.asset(modelContent.image,
              width: screenWidth*0.92,
              height: screenHeight*0.35,
              fit: BoxFit.fill,
            ),
          ),
           ClipRRect(
             borderRadius: BorderRadius.circular(15),
            child:  Container(
            decoration: BoxDecoration(
            color: Colors.black12,
            borderRadius: BorderRadius.circular(15),),
            margin: EdgeInsets.only(top: screenHeight*0.04),
            width: screenWidth*0.9,
            height: screenHeight*0.07,
            child: Row(
              children: [
                SizedBox(width: screenWidth*0.03),
                Stack(
                  alignment: Alignment.center,
                  children: [
                Icon(Icons.circle,
                  color: Color(0xFF672CBC),
                  size: screenWidth*0.09,),
                    Text("1",
                      style: TextStyle(
                        fontSize: screenWidth*0.05,
                        color: Colors.white,
                      ),
                      ),
                  ],
                ),
                SizedBox(width: screenWidth*0.35),

                Image.asset("assets/images/share_icon.png"),
                SizedBox(width: screenWidth*0.04),

                IconButton(onPressed: ()=> modelContent.playSound(),
                    icon: Icon(Icons.play_arrow,
                    color: Color(0xFF672CBC),
                    size: screenWidth*0.09,),
                ),
                SizedBox(width: screenWidth*0.04),
                Image.asset("assets/images/copy_icon.png"),
              ],
            ),
          ),
    ),
            SizedBox(height: screenHeight*0.02),
            Expanded(
            child: ListView(
              padding: EdgeInsets.only(right: screenWidth*0.05),
             children: [
            Text(modelContent.Quran,
              textAlign: TextAlign.right,
              style: GoogleFonts.amiri(
                fontSize: screenWidth*0.1,
                color: Colors.black,
              ),
            ),
             ],
            ),
            ),
        ],
      ),
    );
  }
}




