import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:test_app/AppTehme.dart';
import 'package:test_app/settings/settings_provider.dart';
import 'package:test_app/sura_detail/quran_tab.dart';

class SuraDetail extends StatefulWidget {
  
  static String routeName ="sura/detail";
  @override
  State<SuraDetail> createState() => _SuraDetailState();
}
class _SuraDetailState extends State<SuraDetail> {
  List<String>ayat = [];
  late  suraDetailArgs args;
  @override
  Widget build(BuildContext context) {
     args = ModalRoute.of(context)!.settings.arguments as suraDetailArgs;
     if(ayat.isEmpty){loadSuraFile();} 
    return Container(  
      decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Provider.of<SettingsProvider>(context).backgroundpath),
              fit: BoxFit.cover,
            ),
          ),
      child: Scaffold(
        appBar: AppBar(
          title: Text(args.suraName),
        ),
        body: Container(
          padding: EdgeInsets.all(28),
          margin: EdgeInsets.all(49),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color:Provider.of<SettingsProvider>(context).isdark
          ?AppTheme.dark
            :AppTheme.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                args.suraName,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                height: 2,
                color: AppTheme.primaryColor,
              ),
              const SizedBox(height: 16),
              Expanded(
                child:
                ayat.isEmpty ? Center(
                  child: CircularProgressIndicator(
                    color: AppTheme.primaryColor,))
                : ListView.builder(
                  itemBuilder: (_, index) => Center(
                    child: Text(
                      ayat[index],
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  itemCount: ayat.length,
                ),
              ),
            ],
          ),
        ),
      ),
      );
  }
   Future<void> loadSuraFile()async{
    String sura = await rootBundle.loadString("assets/file/${args.index +1}.txt");
   ayat = sura.split("\r\n");
   setState(() {});
   }
}