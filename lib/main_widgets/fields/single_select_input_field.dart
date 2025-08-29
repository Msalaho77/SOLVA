import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';
import 'package:solva/main_models/select_option.dart';

class SingleSelectInputField extends StatelessWidget {
  final String labelText;
  final String? hintText;
  final List<SelectOption> valueSet;
  final SelectOption? value;
  final Function(SelectOption?)? onChanged;
  final bool withBottomPadding;
  final bool isRequiredAsterisk;
  final String? Function(SelectOption?)? validator;

  const SingleSelectInputField({
    super.key,
    required this.labelText,
    this.hintText,
    required this.valueSet,
    this.value,
    this.onChanged,
    this.withBottomPadding = true,
    this.isRequiredAsterisk = false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: withBottomPadding ? 16.0 : 0.0),
      child: Column(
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
          DropdownButtonFormField<SelectOption>(
            value: value,
            validator: validator,
            hint: hintText != null
                ? Text(
              tr(hintText!),
              style: AppTextStyles.w400.copyWith(fontSize: 14.sp, color: Colors.grey.shade500),
            )
                : null,
            items: valueSet.map((option) {
              return DropdownMenuItem<SelectOption>(
                value: option,
                child: Text(tr(option.label), style: AppTextStyles.w400.copyWith(fontSize: 14)),
              );
            }).toList(),
            onChanged: onChanged,
            isExpanded: true,
            icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade600),
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: BorderSide(color: Styles.BORDER_COLOR),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: BorderSide(color: Styles.BORDER_COLOR),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: BorderSide(color: Styles.RED_COLOR, width: 1.5),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
            ),
            dropdownColor: Colors.white,
            borderRadius: BorderRadius.circular(8.r),
          ),
        ],
      ),
    );
  }
}