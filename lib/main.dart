import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:test_app/AppTehme.dart';
import 'package:test_app/Home_Page.dart';
import 'package:test_app/hateth_detail/hadeth_detail.dart';
import 'package:test_app/l10n/app_localizations.dart';

import 'package:test_app/settings/settings_provider.dart';

import 'package:test_app/sura_detail/sura_detail.dart';







void main() {
  runApp(ChangeNotifierProvider(
    create: (_)=> SettingsProvider(), 
    child:  MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);
   
  
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'), // English
        Locale('ar'), // Arabic
      ],
      locale: settingsProvider.locale,
      routes: {
        HomePage.routeName: (context) => HomePage(),
        SuraDetail.routeName: (context) => SuraDetail(),
        HadethDetail.routeName: (context) => HadethDetail(),
      },
      theme: AppTheme.LightTheme,
      darkTheme: AppTheme.DarkTheme,
      themeMode: settingsProvider.themeMode,

    );
  }
}
