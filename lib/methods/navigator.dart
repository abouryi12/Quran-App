import 'package:flutter/material.dart';
Future navigator(BuildContext context, Widget widget){
   return Navigator.push(context, MaterialPageRoute(builder: (context)=> widget));
}