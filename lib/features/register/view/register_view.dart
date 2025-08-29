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
import '../widget/user_role_selector.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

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
                  SizedBox(height: 20.h),
                  Text(
                    tr("Create Account"),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.w600.copyWith(fontSize: 32.sp, color: Styles.WHITE_COLOR),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    tr("Fill in your details to get started"),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.w400.copyWith(fontSize: 16.sp, color: Styles.WHITE_COLOR.withOpacity(0.8)),
                  ),
                  SizedBox(height: 32.h),
                  UserRoleSelector(
                    onRoleChanged: (selectedRole) {
                      print('Selected Role: $selectedRole');
                    },
                  ),
                  SizedBox(height: 24.h),
                  TextInputField(
                    labelText: tr("Full Name"),
                    prefixIcon: Padding(
                      padding:  EdgeInsets.all(11),
                      child: SvgPicture.asset(Constants.getSvg("profile"), color: Styles.ACCENT_COLOR),
                    ),
                  ),
                  TextInputField(
                    labelText: tr("Email Address"),
                    prefixIcon: Icon(Icons.email_outlined, color: Styles.ACCENT_COLOR),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  TextInputField(
                    labelText: tr("Password"),
                    prefixIcon: Padding(padding: EdgeInsets.all(11),
                      child: SvgPicture.asset(Constants.getSvg("lock"),color: Styles.ACCENT_COLOR,),
                    ),
                    keyboardType: TextInputType.visiblePassword,
                  ),
                  TextInputField(
                    labelText: tr("Confirm Password"),
                    prefixIcon: Padding(padding: EdgeInsets.all(11),
                      child: SvgPicture.asset(Constants.getSvg("lock"),color: Styles.ACCENT_COLOR,),
                    ),
                    keyboardType: TextInputType.visiblePassword,
                    withBottomPadding: false,
                  ),
                  SizedBox(height: 40.h),
                  CustomButton(
                    text: tr("Create Account"),
                    color: Styles.ACCENT_COLOR,
                    txtColor: Styles.PRIMARY_COLOR,
                    onTap: () {},
                  ),
                  SizedBox(height: 24.h),
                  _buildLoginLink(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          tr("Already have an account?"),
          style: AppTextStyles.w400.copyWith(color: Styles.WHITE_COLOR.withOpacity(0.8)),
        ),
        TextButton(
          onPressed: () => CustomNavigator.push(Routes.LOGIN,replace: true,clean:true),
          child: Text(
            tr("Sign In"),
            style: AppTextStyles.w600.copyWith(
              color: Styles.ACCENT_COLOR,
            ),
          ),
        ),
      ],
    );
  }
}