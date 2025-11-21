import 'package:flutter/material.dart';

class AppTheme{
  static const  Color scaffoldBackgroundColor=Colors.white; // here Color is datatype, even without it dart allows type inference with var, const so its automatically assigns the datatype
  static const Color appBarColor= Color.fromARGB(255, 140, 91, 144);// const- value is known at the compile time
  static const Color appBarIconColor=Colors.black;// final - value is known at the run time
  static const Color appBarTitleColor=Colors.black;
  static const Color bodyTextColor=Colors.black;
  static const Color displayLargeColor=Colors.orange;
  static const Color displayMediumColor=Colors.black;
  static const Color titleMediumColor=Colors.black;
  static const Color dialogBackgroundColor=Colors.blue;
  static const Color inputEnabledBorderColor=Colors.grey;
  static const Color inputFocusedBorderColor=Colors.orange;
  static const Color inputBorderColor=Colors.grey;
  static const Color inputLabelStyleColor=Colors.black;
  static const Color inputHintStyleColor=Colors.black;
  static const Color elevatedButtonBackgroundColor=Colors.white;
  static const Color elevatedButtonForegroundColor=Colors.black;

  
static ThemeData  lightTheme(BuildContext context)
{
  return ThemeData(
    brightness:Brightness.light,
    scaffoldBackgroundColor: scaffoldBackgroundColor,
    fontFamily:"Roboto",

    appBarTheme: AppBarTheme
    (
      color:appBarColor,
      elevation:0,
      iconTheme: IconThemeData(color:appBarIconColor),
      titleTextStyle:TextStyle( color:appBarTitleColor,
      fontSize: 20,
      fontWeight:FontWeight.bold,)
      ),

    textTheme: TextTheme(
      bodyLarge:TextStyle(color:bodyTextColor),
      bodyMedium:TextStyle(color:bodyTextColor),
      bodySmall:TextStyle(
        color: Color.fromARGB(255, 253, 250, 250),
          //fontFamily: 'Roboto',
          fontWeight: FontWeight.bold,
          fontSize: 12,
      ),
      headlineMedium: TextStyle(fontSize: 14, color: displayMediumColor),
        headlineLarge: TextStyle(fontSize: 18, color: bodyTextColor),
        displayLarge: TextStyle(
          //fontFamily: 'Roboto',
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: displayLargeColor,
        ),
      labelSmall: TextStyle(
      color:bodyTextColor,
      //fontFamily: 'Roboto',
    ),
    ),

    

    elevatedButtonTheme:ElevatedButtonThemeData(
      style:ElevatedButton.styleFrom(
        backgroundColor:elevatedButtonBackgroundColor,
        foregroundColor:elevatedButtonForegroundColor,
      )
    )

  );
}
static ThemeData darkTheme(BuildContext context) {
    return ThemeData(
      brightness: Brightness.dark,
      
      scaffoldBackgroundColor: Colors.black,
      fontFamily: "Cursive",
      appBarTheme: const AppBarTheme(
        color:Color.fromARGB(255, 18, 16, 18),
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Colors.white),
        bodyMedium: TextStyle(color: Colors.white70),
        bodySmall: TextStyle(
          color: Colors.white60,
          //fontFamily: 'Roboto',
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        headlineMedium: TextStyle(fontSize: 14, color: Colors.white),
        headlineLarge: TextStyle(fontSize: 18, color: Colors.white),
        displayLarge: TextStyle(
          //fontFamily: 'Roboto',
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Colors.orange,
        ),
        labelSmall: TextStyle(
          color: Colors.white70,
          //fontFamily: 'Roboto',
          fontSize: 12,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),
    );
  }
}




