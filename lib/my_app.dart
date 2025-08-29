import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:solva/navigation/custom_navigation.dart';
import 'package:solva/navigation/routes.dart';
import 'package:solva/network/network_layer.dart';
import 'package:solva/utiltiy/unfocus.dart';
import 'app_config/providers.dart';
import 'package:provider/provider.dart';
import 'package:solva/core/app_storage.dart';
import 'helper/app_theme.dart';
import 'helper/theme_provider.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  @override
  void initState() {
    // NotificationHelper.onInit();
    super.initState();
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    String? savedThemeMode = AppStorage.getString('themeMode');
    if (savedThemeMode == 'dark') {
      setState(() {_themeMode = ThemeMode.dark;});
    } else {
      setState(() {_themeMode = ThemeMode.light;});
    }
  }

  Future<void> _saveThemeMode(ThemeMode themeMode) async {
    AppStorage.setString('themeMode', themeMode == ThemeMode.dark ? 'dark' : 'light');
  }

  void _changeThemeMode(ThemeMode newThemeMode) {
    setState(() {_themeMode = newThemeMode;});
    _saveThemeMode(newThemeMode);
  }
  @override
  Widget build(BuildContext context) {
    Network.lang = context.locale.languageCode;
    log("Accept-Language ::: ${Network.lang}");
    SystemChrome.setPreferredOrientations(
      [
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ],
    );

    // return MultiBlocProvider(      // <--- (1) تم تعطيل هذا السطر
    //   providers: ProviderList.providers,
    // child: ChangeNotifierProvider<ThemeProvider>( // <--- (2) تم تعطيل هذا السطر
    return ChangeNotifierProvider<ThemeProvider>( // <--- (3) تم إرجاع هذا الويدجت مباشرة
      create: (_) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          SystemChrome.setSystemUIOverlayStyle(
            SystemUiOverlayStyle.light.copyWith(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: themeProvider.currentThemeMood ==
                  ThemeMode.light ? Brightness.dark : Brightness.light,
              statusBarBrightness: themeProvider.currentThemeMood ==
                  ThemeMode.light ? Brightness.light : Brightness.dark,
            ),
          );
          return MaterialApp(
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
              child: UnFocus(child: child ?? Container()),
            ),
            initialRoute: Routes.SPLASH,
            navigatorKey: CustomNavigator.navigatorState,
            onGenerateRoute: CustomNavigator.onCreateRoute,
            navigatorObservers: [
              CustomNavigator.routeObserver,
            ],
            debugShowCheckedModeBanner: false,
            scaffoldMessengerKey: CustomNavigator.scaffoldState,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            title: "SOLVA",
            themeMode: themeProvider.currentThemeMood,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
          );
        },
      ),
      // ),      // <--- (4) تم تعطيل هذا القوس
    );
  }
  // @override
  // Widget build(BuildContext context) {
  //   Network.lang = context.locale.languageCode;
  //   log("Accept-Language ::: ${Network.lang}");
  //   SystemChrome.setPreferredOrientations(
  //     [
  //       DeviceOrientation.portraitUp,
  //       DeviceOrientation.portraitDown,
  //       DeviceOrientation.landscapeLeft,
  //       DeviceOrientation.landscapeRight,
  //     ],
  //   );
  //
  //   return MultiBlocProvider(
  //     providers: ProviderList.providers,
  //     child: ChangeNotifierProvider<ThemeProvider>(
  //       create: (_) => ThemeProvider(),
  //       child: Consumer<ThemeProvider>(
  //         builder: (context, themeProvider, child) {
  //           SystemChrome.setSystemUIOverlayStyle(
  //             SystemUiOverlayStyle.light.copyWith(
  //               statusBarColor: Colors.transparent,
  //               statusBarIconBrightness: themeProvider.currentThemeMood ==
  //                   ThemeMode.light ? Brightness.dark : Brightness.light,
  //               statusBarBrightness: themeProvider.currentThemeMood ==
  //                   ThemeMode.light ? Brightness.light : Brightness.dark,
  //             ),
  //           );
  //           return MaterialApp(
  //             builder: (context, child) => MediaQuery(
  //               data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
  //               child: UnFocus(child: child ?? Container()),
  //             ),
  //             initialRoute: Routes.SPLASH,
  //             navigatorKey: CustomNavigator.navigatorState,
  //             onGenerateRoute: CustomNavigator.onCreateRoute,
  //             navigatorObservers: [
  //               CustomNavigator.routeObserver,
  //             ],
  //             debugShowCheckedModeBanner: false,
  //             scaffoldMessengerKey: CustomNavigator.scaffoldState,
  //             localizationsDelegates: context.localizationDelegates,
  //             supportedLocales: context.supportedLocales,
  //             locale: context.locale,
  //             title: "SOLVA",
  //             themeMode: themeProvider.currentThemeMood,
  //             theme: AppTheme.lightTheme,
  //             darkTheme: AppTheme.darkTheme,
  //           );
  //         },
  //       ),
  //     ),
  //   );
  // }
}