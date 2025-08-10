import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart' hide Radio ;
import 'package:test_app/AppTehme.dart';
import 'package:test_app/radio/radio_model.dart';

class RadioItem extends StatelessWidget {
  final Radio radio;
  final AudioPlayer audioPlayer;
  const RadioItem({super.key, required this.radio, required this.audioPlayer});
 
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width,
    child: Column(
      children: [
        Text(radio.name??"",style:  TextTheme.of(context).titleLarge),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: ()async{
               await audioPlayer.play(UrlSource(radio.url!));
              },
             icon: Icon(Icons.play_arrow, 
             size: 40, 
             color: AppTheme.primaryColor,
             ),
             ),
              IconButton(
              onPressed: (){
                audioPlayer.stop();
              },
             icon: Icon(Icons.stop, 
             size: 40, 
             color: AppTheme.primaryColor,
             ),
             ),
          ],
        )
      ],
    ),
            ); 
  }
}