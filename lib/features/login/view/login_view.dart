import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:solva/helper/constants.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';
import 'package:solva/main_widgets/custom_button.dart';
import 'package:solva/main_widgets/fields/text_input_field.dart';
import 'package:solva/navigation/custom_navigation.dart';
import 'package:solva/navigation/routes.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(gradient: Styles.PRIMARY_GRADIENT),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 60.h),
                  Text(
                    tr("Welcome Back!"),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.w600.copyWith(fontSize: 32.sp, color: Styles.WHITE_COLOR),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    tr("Please enter your details to sign in"),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.w400.copyWith(fontSize: 16.sp, color: Styles.WHITE_COLOR.withOpacity(0.8)),
                  ),
                  SizedBox(height: 48.h),
                  TextInputField(
                    labelText: tr("Email Address"),
                    prefixIcon: Icon(Icons.email_outlined, color: Styles.ACCENT_COLOR),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  TextInputField(
                    labelText: tr("Password"),
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(11),
                      child: SvgPicture.asset(Constants.getSvg("lock"), color: Styles.ACCENT_COLOR),
                    ),
                    keyboardType: TextInputType.visiblePassword,
                    withBottomPadding: false,
                  ),
                  _buildForgotPasswordLink(),
                  SizedBox(height: 32.h),
                  CustomButton(
                    text: tr("Sign In"),
                    color: Styles.ACCENT_COLOR,
                    txtColor: Styles.PRIMARY_COLOR,
                    onTap: ()=>CustomNavigator.push(Routes.HOME,clean: true,replace: true),
                  ),
                  SizedBox(height: 24.h),
                  _buildRegisterLink(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildForgotPasswordLink() {
    return Container(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {},
        child: Text(
          tr("Forgot Password?"),
          style: AppTextStyles.w500.copyWith(color: Styles.ACCENT_COLOR),
        ),
      ),
    );
  }

  Widget _buildRegisterLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          tr("Don't have an account?"),
          style: AppTextStyles.w400.copyWith(color: Styles.WHITE_COLOR.withOpacity(0.8)),
        ),
        TextButton(
          onPressed: () => CustomNavigator.push(Routes.REGISTER,clean: true,replace: true),
          child: Text(
            tr("Sign Up"),
            style: AppTextStyles.w600.copyWith(
              color: Styles.ACCENT_COLOR,
            ),
          ),
        ),
      ],
    );
  }
}