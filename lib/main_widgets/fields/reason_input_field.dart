import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';

class ReasonInputField extends StatelessWidget {
  final String labelText;
  final String hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final bool withBottomPadding;
  final bool isRequiredAsterisk;
  final FormFieldValidator<String>? validator;

  const ReasonInputField({
    super.key,
    this.labelText = "Reason",
    this.hintText = "Enter reason for request...",
    this.controller,
    this.onChanged,
    this.withBottomPadding = true,
    this.isRequiredAsterisk = false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              tr(labelText),
              style: AppTextStyles.w400.copyWith(fontSize: 14.sp, color: Styles.BLACK_COLOR),
            ),
            if (isRequiredAsterisk)
              Text(
                " *",
                style: AppTextStyles.w500.copyWith(fontSize: 14.sp, color: Styles.RED_COLOR),
              ),
          ],
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: controller,
          onChanged: onChanged,
          validator: validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          maxLines: 5,
          minLines: 3,
          style: AppTextStyles.w400.copyWith(fontSize: 14.sp, color: Styles.BLACK_COLOR),
          decoration: InputDecoration(
            hintText: tr(hintText),
            hintStyle: AppTextStyles.w400.copyWith(fontSize: 14.sp, color: Styles.GREY_COLOR),
            filled: true,
            fillColor: Styles.WHITE_COLOR,
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: Styles.BORDER_COLOR, width: 1),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: Styles.BORDER_COLOR, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 1.5),
            ),
            errorStyle: TextStyle(color: Styles.RED_COLOR),
          ),
        ),
        if (withBottomPadding) SizedBox(height: 16.h),
      ],
    );
  }
}