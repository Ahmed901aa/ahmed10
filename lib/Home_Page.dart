import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_app/AppTehme.dart';
import 'package:test_app/l10n/app_localizations.dart';
import 'package:test_app/radio/radio_tab.dart';
import 'package:test_app/settings/settings_provider.dart';
import 'package:test_app/sura_detail/quran_tab.dart';
import 'package:test_app/hateth_detail/hadeth_tab.dart';
import 'package:test_app/tabs/sebha_tab.dart';
import 'package:test_app/settings/setting_tab.dart';

class HomePage extends StatefulWidget {
   HomePage({super.key});

  static const String routeName="/";

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  List<Widget> tabs = [
   QuranTab(),
    HadethTab(),
    RadioTab(),
   SebhaTab(),
   SettingTab(),
  ];

  @override
  Widget build(BuildContext context) {
      SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);
    return Container(
      decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                settingsProvider.themeMode == ThemeMode.light
             ? "assets/images/default_bg.png"
             : "assets/images/dark_bg.png"
                ),
              fit: BoxFit.cover,
            ),
          ),
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppLocalizations.of(context)!.alhamdulillah), // Replace with appropriate title
        
        ),
        
        backgroundColor: Colors.transparent,
        body: tabs[currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) {
            
            setState((){
              currentIndex = index;
            });
          },
         
          items: [
            BottomNavigationBarItem(
              icon: ImageIcon(
                AssetImage("assets/images/icon_quran.png"),
              ),
              label: "quran",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(
                AssetImage("assets/images/icon_hadeth.png"),
              ),
              label: "hadeth",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(
                AssetImage("assets/images/icon_radio.png"),
              ),
              label: "tadio",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(
                AssetImage("assets/images/icon_sebha.png"),
              ),
              label: "sebha",
            ),
             BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              label: "sebha",
            ),
          ],
        ),
      ),
    );
  }
}