import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solva/helper/constants.dart';
import 'package:solva/navigation/custom_navigation.dart';
import 'package:solva/navigation/routes.dart';

class AppBarActions {

  static List<Widget> get defaultActions {
    return [
      InkWell(
        child: Image.asset(Constants.getAsset("bell"), height: 24.h, width: 24.w),
        onTap: () => CustomNavigator.push(Routes.NOTIFICATIONS),
      ),
      InkWell(
        child: Image.asset(Constants.getAsset("setting"), height: 24.h, width: 24.w),
        onTap: () => CustomNavigator.push(Routes.SETTINGS),
      ),
      SizedBox(width: 7.w),
    ];
  }
}