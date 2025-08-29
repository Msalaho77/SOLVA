import 'package:flutter/material.dart';

abstract class Styles {
  static const Color WHITE_COLOR = Color(0xffFFFFFF);
  static const Color BLACK_COLOR = Color(0xff000000);
  static const Color TRANSPARENT_COLOR = Colors.transparent;
  static const Color PRIMARY_COLOR = Color(0xff284B63);
  static const Color ACCENT_COLOR = Color(0xFFD9D9D9);
  static const Color BORDER_COLOR = Color(0xffB3B3B3);
  static const Color GREY_TEXT_COLOR = Color(0xffE6E6E6);
  static const Color RED_COLOR = Color(0xffC8102E);
  static const Color HINT_TEXT_COLOR = Color(0xffB3B3B3);
  static const Color LIGHT_GREY_COLOR = Color(0xffc7c5c5);
  static const Color DARK_MODE_LIGHT_BLACK = Color(0xff252525);
  static const Color DARK_MODE_PRIMARY = Color(0xff071D33);
  static const Color GREY_COLOR = Color(0xff8E98A8);
  static const Color DARK_GREY_COLOR = Color(0xff6A6A6A);
  static const Color GREEN_COLOR = Color(0xff31B502);
  static const Color ORANGE_COLOR = Color(0xffF98939);
  static const Color BLUE_COLOR = Color(0xff2563EB);
  static const Color SIAN_COLOR = Color(0xff3C6E71);
  static const Color BABY_BLACK_COLOR = Color(0xff353535);

  static const PRIMARY_GRADIENT = LinearGradient(
    colors: [
      Color(0xff212F45),
      Color(0xff284B63),
      Color(0xff0C2D48),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static List<Color> BACKGROUND_GRADIENT = [
    Color(0xffD1D3FF),
    Color(0xffF0EFF6).withOpacity(0.75),
    Color(0xffF6F6F9),
    Color(0xffFEFEFE),
  ];

  static const SCREEN_PADDING = const EdgeInsets.symmetric(horizontal: 16, vertical: 20);
  static const HORIZONTAL_PADDING = const EdgeInsets.symmetric(horizontal: 16, vertical: 20);
  static const VERTICAL_PADDING = const EdgeInsets.symmetric(horizontal: 16, vertical: 20);

  static const String FONT_EN = 'en';
  static const String FONT_AR = 'ar';
  static BorderRadius borderRadius = BorderRadius.circular(10.0);

  static final Widget logo = Image.asset(
    'assets/images/logo.png',
    height: 190.0,
    width: 250.0,
    fit: BoxFit.contain,
  );
  static final Widget splash = Image.asset(
    'assets/splash.png',
    height: 158.0,
    width: 180.0,
  );

  static Widget divider({double? ver, double? hor, double? thickness}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hor ?? 0, vertical: ver ?? 0),
      child: Divider(color: Colors.grey[600], thickness: thickness ?? 0.5, height: 4),
    );
  }
}
