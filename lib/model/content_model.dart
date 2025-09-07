import 'package:audioplayers/audioplayers.dart';
class ModelContent{
  final String appText;
  final String image;
  final String Quran;
  final String sound;
  ModelContent({required this.appText,required this.image,required this.Quran,required this.sound});
   void playSound(){
    final player = AudioPlayer();
    player.play(AssetSource(sound));

  }
}