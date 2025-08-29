import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solva/helper/constants.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';
import 'package:solva/main_widgets/custom_loading.dart';

class CheckInOutButton extends StatelessWidget {
  final String initialState;
  final bool isLoading;
  final VoidCallback onPressed;

  const CheckInOutButton({
    super.key,
    required this.initialState,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final bool isCheckedIn = (initialState == "IN");
    final String buttonText = isCheckedIn ? "Check Out" : "Check In";
    final Color buttonColor = isCheckedIn ? Styles.ORANGE_COLOR : Styles.GREEN_COLOR;

    return SizedBox(
      width: 124.25.w,
      height: 40.0.h,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          disabledBackgroundColor: buttonColor.withOpacity(0.6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          elevation: 2,
          padding: EdgeInsets.zero,
        ),
        child: isLoading ? Center(
          child: SizedBox(
            width: 24.w, height: 24.w,
            child: CustomLoading(color: Styles.WHITE_COLOR,),
          ),
        ) : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              buttonText,
              style:AppTextStyles.w400.copyWith(fontSize: 14.sp,color: Styles.WHITE_COLOR)
            ),
            SizedBox(width:5.w),
            Image.asset(
              Constants.getAsset("finger_print"),
              color: Styles.WHITE_COLOR,
              width: 20.25.w,
              height: 27.h,
            ),
          ],
        ),
      ),
    );
  }
}