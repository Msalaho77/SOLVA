import 'package:flutter/material.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppBarContent extends StatelessWidget {
  const AppBarContent({Key? key, required this.title, required this.subtitle}) : super(key: key);

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: AppTextStyles.w400.copyWith(fontSize: 24, color: Styles.WHITE_COLOR),
          ),
          Text(
            subtitle,
            style: AppTextStyles.w300.copyWith(fontSize: 16, color:Styles.WHITE_COLOR),
          ),
          SizedBox(height: 30.h,)
        ],
      ),
    );
  }
}