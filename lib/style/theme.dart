import 'package:flutter/material.dart';
import 'package:toast/constants/constants.dart';
import 'package:toast/style/color_constants.dart';

final theme = ThemeData(
  useMaterial3: true,
  textTheme: const TextTheme(
    // titleLarge: TextStyle(
    //   fontSize: 30.0,
    //   fontWeight: FontWeight.w400,
    //   color: Colors.blue,
    // ),
    // titleMedium: TextStyle(
    //   fontSize: 16.0,
    //   fontWeight: FontWeight.w400,
    //   color: Colors.blueGrey,
    // ),
    // titleSmall: TextStyle(
    //   fontSize: 10.0,
    //   fontWeight: FontWeight.w400,
    //   color: Colors.blue,
    // ),
    // bodyLarge: TextStyle(
    //   fontSize: 22.0,
    //   color: Colors.blueGrey,
    //   fontWeight: FontWeight.w400,
    // ),
    // bodyMedium: TextStyle(
    //   fontSize: 18.0,
    //   color: Colors.blueGrey,
    //   fontWeight: FontWeight.w400,
    // ),
    // bodySmall: TextStyle(
    //   fontSize: 16.0,
    //   color: Colors.blueGrey,
    //   fontWeight: FontWeight.w400,
    // ),
    // headlineLarge: TextStyle(
    //   fontSize: 36.0,
    //   fontWeight: FontWeight.w400,
    //   color: Colors.red,
    // ),
    // headlineMedium: TextStyle(
    //   fontSize: 26.0,
    //   fontWeight: FontWeight.w400,
    //   color: Colors.red,
    // ),
    // headlineSmall: TextStyle(
    //   fontSize: 16.0,
    //   fontWeight: FontWeight.w400,
    //   color: Colors.red,
    // ),
    // displayLarge: TextStyle(
    //   fontSize: 36.0,
    //   fontWeight: FontWeight.w400,
    //   color: Colors.pink,
    // ),
    // displayMedium: TextStyle(
    //   fontSize: 26.0,
    //   fontWeight: FontWeight.w400,
    //   color: Colors.pink,
    // ),
    // displaySmall: TextStyle(
    //   fontSize: 16.0,
    //   fontWeight: FontWeight.w400,
    //   color: Colors.pink,
    // ),
    // labelLarge: TextStyle(
    //   fontSize: 36.0,
    //   fontWeight: FontWeight.w400,
    //   color: Colors.amber,
    // ),
    // labelMedium: TextStyle(
    //   fontSize: 26.0,
    //   fontWeight: FontWeight.w400,
    //   color: Colors.amber,
    // ),
    // labelSmall: TextStyle(
    //   fontSize: 16.0,
    //   fontWeight: FontWeight.w400,
    //   color: Colors.amber,
    // ),
  ),
  fontFamily: Constants.mainFontfamily,
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: ButtonStyle(
      foregroundColor: ColorConstants.outlineButtonFillColor,
      padding: WidgetStateProperty.all<EdgeInsets>(
        const EdgeInsets.only(left: 16.0, top: 10.0, right: 16.0, bottom: 10.0),
      ),
      overlayColor: WidgetStateProperty.resolveWith((states) => Colors.red),
      side: WidgetStateProperty.all<BorderSide>(
        BorderSide(width: 1.0, color: ColorConstants.borderButtonColor),
      ),
      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(27.0)),
      ),
    ),
  ),
  // colorScheme: ColorScheme.fromSeed(
  //   seedColor: Colors.blueGrey,
  //   primary: Colors.blueGrey,
  // ),
  appBarTheme: const AppBarTheme(
    backgroundColor: ColorConstants.backgroundSurfaceColor,
  ),
  scaffoldBackgroundColor:ColorConstants.backgroundSurfaceColor,
  // sliderTheme: const SliderThemeData(
  //   valueIndicatorColor: Constants.mainShadowColor,
  //   valueIndicatorTextStyle: TextStyle(
  //     color: Colors.blueGrey,
  //     fontSize: 18.0,
  //     fontWeight: FontWeight.w600,
  //   ),
  // ),
  // tabBarTheme: const TabBarTheme(
  //   labelStyle: TextStyle(fontSize: 18, color: Colors.orange),
  //   indicatorColor: Colors.orange,
  //   unselectedLabelStyle: TextStyle(fontSize: 16.0, color: Colors.blueGrey),
  // ),
  inputDecorationTheme: InputDecorationTheme(
    floatingLabelBehavior: FloatingLabelBehavior.always,
    contentPadding: const EdgeInsets.only(
      left: 16.0,
      top: 16.0,
      bottom: 16.0,
      right: 16.0,
    ),
    labelStyle: const TextStyle(color: Colors.blueGrey, fontSize: 18.0),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: ColorConstants.inputTextEnableColor),
      borderRadius: BorderRadius.circular(16.0),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: ColorConstants.inputTextFocusColor),
      borderRadius: BorderRadius.circular(16.0),
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: ColorConstants.inputTextEnableColor),
      borderRadius: BorderRadius.circular(16.0),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: ColorConstants.textInfoOrangeColor),
      borderRadius: BorderRadius.circular(16.0),
    ),
    filled: true,
    fillColor: Colors.white,
    // hintStyle: TextStyle(
    //   fontFamily: Constants.interFontFamily,
    //   color: Colors.grey,
    //   fontWeight: FontWeight.w400,
    // ),
  ),
  // datePickerTheme: const DatePickerThemeData(
  //   headerBackgroundColor: Colors.blueGrey,
  //   headerForegroundColor: Colors.white,
  //   backgroundColor: Colors.white,
  //   headerHeadlineStyle: TextStyle(fontSize: 16.0),
  //   cancelButtonStyle: ButtonStyle(
  //     backgroundColor: WidgetStatePropertyAll(Colors.white),
  //     textStyle: WidgetStatePropertyAll<TextStyle>(
  //       TextStyle(
  //         fontSize: 20.0,
  //       ),
  //     ),
  //     padding: WidgetStatePropertyAll<EdgeInsets>(
  //       EdgeInsets.fromLTRB(15.0, 5.0, 15.0, 5.0),
  //     ),
  //   ),
  //   confirmButtonStyle: ButtonStyle(
  //     foregroundColor: WidgetStatePropertyAll(Colors.white),
  //     textStyle: WidgetStatePropertyAll<TextStyle>(
  //       TextStyle(
  //         fontSize: 20.0,
  //       ),
  //     ),
  //     padding: WidgetStatePropertyAll<EdgeInsets>(
  //       EdgeInsets.all(5.0),
  //     ),
  //     backgroundColor: WidgetStatePropertyAll(Colors.blueGrey),
  //   ),
  // ),
  dividerTheme: const DividerThemeData(
    color: ColorConstants.inputTextEnableColor,
  ),
  bottomSheetTheme: BottomSheetThemeData(backgroundColor: Colors.white),
);
