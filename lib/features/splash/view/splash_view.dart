import "dart:async";
import "package:flutter/material.dart";
import "../../../helper/constants.dart";
import "../../../navigation/custom_navigation.dart";
import "../../../navigation/routes.dart";

class SplashView extends StatefulWidget {
  const SplashView({Key? key}) : super(key: key);

  @override
  _SplashViewState createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    Timer(Duration(seconds: 11), () {
      CustomNavigator.push(Routes.WELCOME);
      // if(AppStorage.getOpenOnboarding == 0) {
      //   CustomNavigator.push(Routes.ONBOARDING, replace: true);
      //   AppStorage.cacheOpenOnboarding(1);
      // } else {
      //   CustomNavigator.push(AppStorage.isLogged ? Routes.MAIN_PAGES : Routes.LOGIN, replace: true);
      // }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xfff0eade),
        body:Center(
            child:Image.asset(Constants.getAsset("solva_splash2"),height: double.infinity,
              width:double.infinity,)
        )
    );
  }
}