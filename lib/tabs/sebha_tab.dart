import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_app/AppTehme.dart';
import 'package:test_app/settings/settings_provider.dart';
import 'package:test_app/l10n/app_localizations.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});
  @override
  State<SebhaTab> createState() => _SebhaTabState();
}
class _SebhaTabState extends State<SebhaTab> {
  int counter = 0;
  int wordIndex = 0;
  @override
  Widget build(BuildContext context) {
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);
    final List<String> tasbeehWords = [
      AppLocalizations.of(context)!.subhanAllah,
      AppLocalizations.of(context)!.alhamdulillah,
      AppLocalizations.of(context)!.allahuAkbar,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [   
            Padding(
              padding:  EdgeInsets.fromLTRB(180, 60, 150, 20),
              child: Image.asset(
                settingsProvider.themeMode == ThemeMode.light
                  ? "assets/images/head_sebha_logo.png"
                  : "assets/images/head_sebha_dark.png",
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(90, 130, 100, 20),
              child: Image.asset(
                settingsProvider.themeMode == ThemeMode.light
                  ? "assets/images/body_sebha_logo.png"
                  : "assets/images/body_sebha_dark.png",
              ),
            ),
          ],
        ),
        Text(
          AppLocalizations.of(context)!.tasbeehCounter, 
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: settingsProvider.isdark ? AppTheme.white : AppTheme.black,
          ),
        ),
        SizedBox(height: 30),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            color:Provider.of<SettingsProvider>(context).isdark
             ?AppTheme.litleDark
             :AppTheme.primaryColor  
          ),
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 32),
          child: Text(
            '$counter',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppTheme.white),
          ),
        ),
        SizedBox(height: 33),
        Container(  
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            color: Provider.of<SettingsProvider>(context).isdark
             ?AppTheme.gold
             :AppTheme.primaryColor     
          ),
          child: GestureDetector(
            onTap: incrementCounter,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 32),
              child: Text(
                tasbeehWords[wordIndex],
                style: TextStyle(
                  color: Provider.of<SettingsProvider>(context).isdark
             ?AppTheme.black
             :AppTheme.white, 
                  fontSize: 25,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
  void incrementCounter() {
    setState(() {
      counter++;
      if (counter >= 30) {
        counter = 0;
        wordIndex = (wordIndex + 1) % 3; // Changed to 3 since we have 3 tasbeeh words
      }
    });
  }
}