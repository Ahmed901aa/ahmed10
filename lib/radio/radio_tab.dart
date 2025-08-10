import 'dart:convert';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart' hide Radio;
import 'package:test_app/AppTehme.dart';
import 'package:test_app/radio/radio_item.dart';
import 'package:http/http.dart'as http ;
import 'package:test_app/radio/radio_model.dart';

class RadioTab extends StatelessWidget {
   RadioTab({super.key});
  final player = AudioPlayer();
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getRadio(), 
      builder: (context , snapshot) {
        if(snapshot.hasData) {
      var  radios = snapshot.data?.radios??[];
           return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset("assets/images/radio_image.png"),
        SizedBox(height: 15,),
        Text("إذاعة القرآن الكريم",style: TextTheme.of(context).headlineSmall,),
        SizedBox(height: 20,),
        SizedBox(
          height: MediaQuery.sizeOf(context).height*.24,
          child: ListView.builder(  
            scrollDirection: Axis.horizontal,
            physics: PageScrollPhysics(),
            itemCount: radios.length,
            itemBuilder: (context,index){
            return RadioItem(
              radio: radios[index],
              audioPlayer: player,
              ); 
          }
          ),
        )
      ],
    );
        }else if (snapshot.hasError){
          Text(snapshot.error.toString());
        }
       return Center(
        child: CircularProgressIndicator(),
       );
      }
      );
  }
  Future <RadiosModel> getRadio()async{
    var url = Uri.parse("https://mp3quran.net/api/v3/radios");
    var respons =  await http.get(url);
    if(respons.statusCode ==200) {
      var bodyString = respons.body;
      var json =jsonDecode(bodyString);
      return RadiosModel.fromJson(json);
    }else {
      throw Exception("faild to load radio");
    }
  }
}