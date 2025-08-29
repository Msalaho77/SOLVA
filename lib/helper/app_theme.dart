import 'package:flutter/material.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';

abstract class AppTheme {
  ///light mode
  static ThemeData get lightTheme {
    return ThemeData(
      fontFamily: 'Poppins-regular',
      fontFamilyFallback:['NotoSansArabic'],
      textTheme: TextTheme(
        displaySmall: AppTextStyles.w700,
        headlineLarge: AppTextStyles.w600,
        headlineMedium: AppTextStyles.w500,
        headlineSmall: AppTextStyles.w400,
        titleLarge: AppTextStyles.w700,
        titleMedium: AppTextStyles.w600,
        titleSmall: AppTextStyles.w500,
        bodyLarge: AppTextStyles.w400,
        bodyMedium: AppTextStyles.w400,
        bodySmall: AppTextStyles.w400,
        labelLarge: AppTextStyles.w600,
        labelMedium: AppTextStyles.w500,
        labelSmall: AppTextStyles.w400,
      ),
      appBarTheme: AppBarTheme(backgroundColor: Styles.PRIMARY_COLOR,),
      colorScheme: ColorScheme(
        brightness: Brightness.light,
        primary: Styles.PRIMARY_COLOR,
        onPrimary: Colors.white,
        secondary: Styles.ACCENT_COLOR,
        onSecondary: Colors.white,
        error: Styles.RED_COLOR,
        onError: Colors.white,
        surface: Styles.WHITE_COLOR,
        onSurface: Styles.BLACK_COLOR,
        background: Styles.ACCENT_COLOR,
        onBackground: Styles.BLACK_COLOR,
      ),
      primaryColor: Styles.PRIMARY_COLOR,
      scaffoldBackgroundColor: Styles.ACCENT_COLOR,
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: Styles.RED_COLOR,
        selectionColor: Styles.PRIMARY_COLOR.withOpacity(0.3),
        selectionHandleColor: Styles.DARK_MODE_PRIMARY,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Styles.RED_COLOR,
        selectedItemColor: Styles.ACCENT_COLOR,
        unselectedItemColor: Styles.GREY_COLOR,
        selectedIconTheme: IconThemeData(
          color: Styles.PRIMARY_COLOR,
        ),
        unselectedIconTheme: IconThemeData(
          color: Styles.GREY_COLOR,
        ),
      ),
    );
  }

  ///Dark mode
  static ThemeData get darkTheme {
    return ThemeData(
      fontFamily: 'Poppins-regular',
      fontFamilyFallback: ['NotoSansArabic'],
      textTheme:TextTheme(
        displaySmall: AppTextStyles.w700.copyWith(color: Colors.white),
        headlineLarge: AppTextStyles.w600.copyWith(color: Colors.white),
        headlineMedium: AppTextStyles.w500.copyWith(color: Colors.white),
        headlineSmall: AppTextStyles.w400.copyWith(color: Colors.white),
        titleLarge: AppTextStyles.w700.copyWith(color: Colors.white),
        titleMedium: AppTextStyles.w600.copyWith(color: Colors.white),
        titleSmall: AppTextStyles.w500.copyWith(color: Colors.white),
        bodyLarge: AppTextStyles.w400.copyWith(color: Colors.white),
        bodyMedium: AppTextStyles.w400.copyWith(color: Colors.white),
        bodySmall: AppTextStyles.w400.copyWith(color: Colors.white),
        labelLarge: AppTextStyles.w600.copyWith(color: Colors.white),
        labelMedium: AppTextStyles.w500.copyWith(color: Colors.white),
        labelSmall: AppTextStyles.w400.copyWith(color: Colors.white),
      ),
      appBarTheme: AppBarTheme(backgroundColor: Styles.DARK_MODE_LIGHT_BLACK,),
      colorScheme: ColorScheme(
        brightness: Brightness.dark,
        primary: Styles.DARK_MODE_PRIMARY,
        onPrimary: Colors.white,
        secondary: Styles.ACCENT_COLOR,
        onSecondary: Colors.white,
        error: Styles.RED_COLOR,
        onError: Colors.white,
        surface: Styles.DARK_MODE_LIGHT_BLACK,
        onSurface: Colors.white,
        background: Styles.BLACK_COLOR,
        onBackground: Colors.white,
      ),
      primaryColor: Styles.DARK_MODE_PRIMARY,
      scaffoldBackgroundColor: Styles.BLACK_COLOR,
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: Styles.DARK_MODE_PRIMARY,
        selectionColor: Styles.GREY_COLOR.withOpacity(0.3),
        selectionHandleColor: Styles.GREY_COLOR,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Styles.BLACK_COLOR,
        selectedItemColor: Styles.DARK_MODE_PRIMARY,
        unselectedItemColor: Styles.GREY_COLOR,
        selectedIconTheme: IconThemeData(
          color: Styles.DARK_MODE_PRIMARY,
        ),
        unselectedIconTheme: IconThemeData(
          color: Styles.GREY_COLOR,
        ),
      ),
    );
  }
}