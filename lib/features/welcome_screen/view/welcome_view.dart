import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solva/helper/constants.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';
import 'package:solva/main_widgets/custom_button.dart';
import 'package:solva/navigation/custom_navigation.dart';
import 'package:solva/navigation/routes.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: Styles.PRIMARY_GRADIENT
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(
                  Constants.getAsset("solva_logo"), color: Styles.ACCENT_COLOR, height: 150,
                ),
                SizedBox(height: 24.h),
                Text(
                  "Welcome to Solva",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.w600.copyWith(fontSize: 28.sp, color: Styles.WHITE_COLOR),
                ),
                SizedBox(height: 12.h),
                Text(
                  "Sign in or create an account to get started.",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.w400.copyWith(fontSize: 16.sp, color: Styles.ACCENT_COLOR),
                ),
                SizedBox(height: 90,),
                CustomButton(
                  text: "Login",
                  color: Styles.TRANSPARENT_COLOR,
                  borderColor: Styles.ACCENT_COLOR,
                  onTap: () => CustomNavigator.push(Routes.LOGIN),
                ),
                SizedBox(height: 16.h),
                CustomButton(
                  text: "Register", color: Styles.ACCENT_COLOR,
                   txtColor: Styles.PRIMARY_COLOR,
                   onTap: () { CustomNavigator.push(Routes.REGISTER);},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}