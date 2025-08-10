import 'package:flutter/material.dart';

class SettingsProvider  with ChangeNotifier{
 bool get isdark =>themeMode == ThemeMode.dark;
 String get backgroundpath => ("assets/images/${isdark? "dark_bg" : "default_bg"}.png");
 bool get isArabic => locale.languageCode == 'ar';
 
  ThemeMode themeMode =ThemeMode.dark;
  Locale locale = const Locale('en');

  
   void ChnageTheme(ThemeMode selectThemeMode){
    themeMode = selectThemeMode;
    notifyListeners();
   }

   void changeLanguage(String languageCode) {
    locale = Locale(languageCode);
    notifyListeners();
   }
}