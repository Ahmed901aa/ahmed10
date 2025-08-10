
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFFB7935F);
    static const Color primaryColordark = Color(0xFF141A2E);

  static const Color backgroundlight = Color(0xFFDFECDB);
  static const Color green = Color(0xFF61E757);
  static const Color white = Color(0xFFffffff);
  static const Color black = Color(0xFF000000);
  static const Color gray = Color(0xFFC8C9CB);
  static const Color dark = Color(0xFF141A2E);
  static const Color gold = Color(0xFFFACC1D);
   static const Color litleDark = Color(0xFFF0F1424);


  static  ThemeData LightTheme = ThemeData(
    primaryColor: primaryColor,
    appBarTheme: AppBarTheme(
      color: Colors.transparent,
      titleTextStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color:black),
        centerTitle: true,
        foregroundColor: black
        
    ),
    
    scaffoldBackgroundColor: Colors.transparent,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
       type: BottomNavigationBarType.fixed,
       backgroundColor: primaryColor,
          unselectedItemColor: Colors.white,
          selectedItemColor: Colors.black,
    ),
    textTheme: TextTheme(
      headlineSmall: TextStyle(fontSize: 25, fontWeight: FontWeight.w400, color: black),
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w400, color: black),
    )
    );
   
    

  
  static ThemeData DarkTheme = ThemeData(
    primaryColor: primaryColor,
    appBarTheme: AppBarTheme(
      color: Colors.transparent,
      titleTextStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color:white),
        centerTitle: true,
        foregroundColor: white
    ),
    scaffoldBackgroundColor: Colors.transparent,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
       type: BottomNavigationBarType.fixed,
       backgroundColor: primaryColordark,
          unselectedItemColor: Colors.white,
          selectedItemColor: Colors.amber,
    ),
    textTheme: TextTheme(
      headlineSmall: TextStyle(fontSize: 25, fontWeight: FontWeight.w400, color: white),
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w400, color: Colors.amber),
    ),
    );
  
  
} 
