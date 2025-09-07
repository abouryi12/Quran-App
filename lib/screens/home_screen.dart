import 'package:flutter/material.dart';
import 'package:muslim_app/component/Item.dart';
import 'package:muslim_app/model/model_compnent.dart';
import '../methods/navigator.dart';
import '../model/content_model.dart';
import 'content_screen.dart';

 class Home extends StatelessWidget {
   Home({super.key,});
  final List<ModelContent> modelContent =[
    ModelContent(
        appText: "Al-Fatiha",
        image: "assets/images/Al_fatiah.png",
        Quran: "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ الرَّحْمَٰنِ الرَّحِيمِ مَالِكِ يَوْمِ الدِّينِ إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينََ",
        sound:"sounds/Al_fatiah.mp3" ),

    ModelContent(appText:"Al-Ikhlas" ,
        image:"assets/images/Al_lkhlas.png",
        Quran:"قُلْ هُوَ اللَّهُ أَحَدٌ اللَّهُ الصَّمَدُ لَمْ يَلِدْ وَلَمْ يُولَدْ وَلَمْ يَكُن لَّهُ كُفُوًا أَحَدٌ",
        sound:"sounds/Al_lkhlas.mp3"),

    ModelContent(
        appText:"Al-Falaq", image: "assets/images/Al_falaq.png",
        Quran: "قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ مِن شَرِّ مَا خَلَقَ وَمِن شَرِّ غَاسِقٍ إِذَا وَقَبَ وَمِن شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ وَمِن شَرِّ حَاسِدٍ إِذَا حَسَدَ",
        sound:"sounds/Al_falaq.mp3"),

    ModelContent(
        appText: "Al-Nisa", image: "assets/images/An_Nas.png",
        Quran: "قُلْ أَعُوذُ بِرَبِّ النَّاسِ مَلِكِ النَّاسِ إِلَٰهِ النَّاسِ مِن شَرِّ الْوَسْوَاسِ الْخَنَّاسِ الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ مِنَ الْجِنَّةِ وَالنَّاسِ",
        sound:"sounds/An_Nas.mp3"),

  ];

  Widget build(BuildContext context) {

   final List<ModelItem> modelItem =[
   ModelItem(Artext: "الفاتحة",
          Entext: "Al-Fatiha",
          numText: 1,
          onTap:()=>navigator(context, Content(modelContent: modelContent[0]),),),
   ModelItem(Artext:" الاخلاص ",
          Entext: "Al-Ikhlas",
          numText: 2 ,
          onTap: ()=>navigator(context, Content(modelContent: modelContent[1]),),),
   ModelItem(
          Artext: "الفلق",
          Entext: "Al-Falaq",
          numText: 3,
          onTap: ()=>navigator(context, Content(modelContent: modelContent[2],),),),
   ModelItem(
         Artext: "الناس",
         Entext: "Al-Nisa",
         numText: 4 ,
         onTap: ()=>navigator(context, Content(modelContent: modelContent[3],),)),
   ];


   double screenWidth = MediaQuery.of(context).size.width;
  double screenHeight = MediaQuery.of(context).size.height;
  return  Scaffold(
 appBar: AppBar(
  toolbarHeight: screenHeight*0.1,
  backgroundColor: Colors.white,
  title: Row(
    children: [
       Icon(Icons.menu,
        color: Color(0xFF8789A3),
         size: screenWidth*0.09,
),
       SizedBox(width: screenWidth*0.07),
      Text("Quran App",
        style: TextStyle(
       fontSize:screenWidth*0.07,
       color: Color(0xFF672CBC),
       fontWeight: FontWeight.bold,
),
),
       SizedBox(width: screenWidth*0.3),
     Icon(Icons.search,
      color: Color(0xFF8789A3),
       size: screenWidth*0.09,
),

],
),
),
  body: Column(
    children: [
      Padding(padding: EdgeInsets.only(right: screenWidth*0.4,bottom: screenHeight*0.02),
       child: Column(
       children: [
     Text("Asslamualaikum",
       style: TextStyle(
      fontSize: screenWidth*0.06,
      color: Color(0xFF8789A3),
),
),
     Text("Tanvir Ahassan",
      style: TextStyle(
     fontSize: screenWidth*0.06,
     color: Colors.black,
        fontWeight: FontWeight.bold,
),
),
       ],
     ),
      ),
     Padding(
         padding: EdgeInsets.only(top: screenHeight*0.01,left: screenWidth*0.01),
        child : Image.asset("assets/images/component_image.png"),
     ),
      Divider(
        color: Colors.black12,
        thickness: 1,
        indent: screenWidth*0.06,
        endIndent: screenWidth*0.06,
      ),
      SizedBox(height: screenHeight*0.03),
      Item(modelItem:modelItem[0]),
      Divider(
        color: Colors.black12,
        thickness: 2,
        indent: screenWidth*0.06,
        endIndent: screenWidth*0.06,
      ),
      Item(modelItem:modelItem[1]),
      Divider(
        color: Colors.black12,
        thickness: 2,
        indent: screenWidth*0.06,
        endIndent: screenWidth*0.06,
      ),
      Item(modelItem:modelItem[2]),
      Divider(
        color: Colors.black12,
        thickness: 2,
        indent: screenWidth*0.06,
        endIndent: screenWidth*0.06,
      ),
      Item(modelItem:modelItem[3]),
      Divider(
        color: Colors.black12,
        thickness: 2,
        indent: screenWidth*0.06,
        endIndent: screenWidth*0.06,
      ),

],
),
);
}
}
