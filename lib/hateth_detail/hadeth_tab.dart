import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:test_app/hateth_detail/hadeth_contant.dart';
import 'package:test_app/hateth_detail/hadeth_detail.dart';

class HadethTab extends StatefulWidget {


  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  List<HadethContant> hadeth =[];
  @override
  Widget build(BuildContext context) { 
    if(hadeth.isEmpty) { loadFile();}
    return Column(
      children: [
        Image.asset("assets/images/hadeth_logo.png",
         height: MediaQuery.of(context).size.height*0.25,
        ),
        Expanded(
          child: ListView.separated(
            itemBuilder: (_,index) => GestureDetector(
              onTap: ()=> Navigator.of(context).pushNamed(
                HadethDetail.routeName,
                arguments: hadeth[index]
              ),
              child: Text(
                hadeth[index].title,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
                ),
            ),
              itemCount: hadeth.length,
              separatorBuilder: (_, _) => SizedBox(height: 12,),
              ),
              ),
      ],
    );
  }
  Future<void> loadFile()async{
    String ahadethText =await rootBundle.loadString("assets/file/ahadeth.txt");  
    List<String> hadethLine = ahadethText.trim().split("#");
    hadeth = hadethLine.map( (hadethLine){
      List<String>hadethFirst = hadethLine.trim().split("\n");
      String title = hadethFirst.first;
      hadethFirst.removeAt(0);
      List<String> content = hadethFirst;
     HadethContant(title: title , contant: content );
     return  HadethContant(title: title , contant: content );
     
    }
    ).toList();
    setState(() {});
  }
}