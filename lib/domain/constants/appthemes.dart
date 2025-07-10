


import 'package:expence_tracker_app/domain/constants/appcolors.dart';
import 'package:flutter/material.dart';

class AppThemes {

  static final ThemeData lightthememode = ThemeData(

    scaffoldBackgroundColor: AppColors.scaffoldlightmode,
    brightness: Brightness.light,

    textTheme: TextTheme(
      bodySmall: TextStyle(color: AppColors.textlightmode),
      bodyLarge: TextStyle(color: AppColors.textlightmode)
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.buttonlightmode,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(29))
      )
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.scaffoldlightmode
    )

  );
  static final ThemeData darkthememode = ThemeData(

      scaffoldBackgroundColor: AppColors.scaffolddarkmode,
      brightness: Brightness.dark,

      textTheme: TextTheme(
          bodySmall: TextStyle(color: AppColors.textdarkmode),
          bodyLarge: TextStyle(color: AppColors.textdarkmode)
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.buttonlightmode,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(29))
          )
      ),
      appBarTheme: AppBarTheme(
          backgroundColor: AppColors.scaffolddarkmode
      )

  );

}