import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solva/helper/theme_provider.dart';
import 'package:solva/main_widgets/custom_button.dart';
import 'package:solva/helper/media_quary_helper.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';
import 'package:solva/navigation/custom_navigation.dart';
import 'package:solva/utiltiy/date_formatter.dart';
import 'package:provider/provider.dart';

class DateInputField extends StatelessWidget {
  const DateInputField({
    super.key,
    this.onChange,
    this.hintText,
    this.labelText,
    this.withBottomPadding = true,
    this.initialValue,
    this.minDate,
    this.maxDate,
    this.prefixIcon,
    this.suffixIcon,
    this.color,
    this.borderColor,
    this.padding,
    this.isRequiredAsterisk = false,
    this.validator,
  });

  final String? hintText;
  final String? labelText;
  final Function(DateTime?)? onChange;
  final bool withBottomPadding;
  final DateTime? initialValue;
  final DateTime? minDate;
  final DateTime? maxDate;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? color;
  final Color? borderColor;
  final EdgeInsetsGeometry? padding;
  final bool isRequiredAsterisk;
  final FormFieldValidator<DateTime>? validator;

  @override
  Widget build(BuildContext context) {
    return FormField<DateTime>(
      initialValue: initialValue,
      validator: validator,
      builder: (FormFieldState<DateTime> state) {
        return Consumer<ThemeProvider>(
          builder: (context, value, child) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (labelText != null)
                Row(
                  children: [
                    Text(
                      labelText ?? "",
                      style: AppTextStyles.w400.copyWith(fontSize: 14, color: Styles.BLACK_COLOR),
                    ),
                    if (isRequiredAsterisk)
                      Text(
                        " *",
                        style: AppTextStyles.w500.copyWith(fontSize: 14, color: Styles.RED_COLOR),
                      ),
                  ],
                ),
              if (labelText != null) const SizedBox(height: 8),
              GestureDetector(
                onTap: () => showBottomSheetDatePicker(
                  onChange: (value) {
                    state.didChange(value);
                    onChange?.call(value);
                  },
                  initValue: state.value,
                  minDate: minDate,
                  maxDate: maxDate,
                ),
                child: Container(
                  height: 56,
                  margin: padding ?? EdgeInsets.zero,
                  decoration: BoxDecoration(
                    color: color,
                    border: Border.all(
                      width: 1,
                      color: state.hasError ? Styles.RED_COLOR : (state.value != null ? Theme.of(context).colorScheme.primary : borderColor ?? Styles.BORDER_COLOR),
                    ),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Row(
                    children: [
                      if (prefixIcon != null)
                        SizedBox(
                          height: 24.h,
                          width: 50.w,
                          child: prefixIcon,
                        ),
                      if (prefixIcon == null) SizedBox(width: 16.w),
                      Expanded(
                        child: Text(
                          state.value != null ? state.value!.toYearMonthDayFormat() : hintText ?? "",
                          style: AppTextStyles.w400.copyWith(fontSize: 14, color: state.value != null ? Styles.BLACK_COLOR : Colors.grey.shade500),
                        ),
                      ),
                      if (suffixIcon == null) SizedBox(width: 16.w),
                      if (suffixIcon != null)
                        SizedBox(
                          height: 24.h,
                          width: 50.w,
                          child: suffixIcon,
                        ),
                    ],
                  ),
                ),
              ),
              if (state.hasError)
                Padding(
                  padding: EdgeInsets.only(top: 8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.error_outline, color: Styles.RED_COLOR, size: 16),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          state.errorText ?? "",
                          style: TextStyle(color: Styles.RED_COLOR, fontSize: 12.sp),
                        ),
                      ),
                    ],
                  ),
                ),
              if (withBottomPadding) SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}

//===============================================================

showBottomSheetDatePicker({required Function(DateTime) onChange, VoidCallback? onPick, DateTime? initValue, DateTime? minDate, DateTime? maxDate}) {
  DateTime effectiveInitialDate = initValue ?? DateTime.now();
  if (minDate != null && effectiveInitialDate.isBefore(minDate)) {
    effectiveInitialDate = minDate;
  }
  if (maxDate != null && effectiveInitialDate.isAfter(maxDate)) {
    effectiveInitialDate = maxDate;
  }
  DateTime date = effectiveInitialDate;

  return showModalBottomSheet(
    isScrollControlled: true,
    context: CustomNavigator.navigatorState.currentContext!,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => OrientationBuilder(
      builder: (context, orientation) {
        return SizedBox(
          height: orientation == Orientation.landscape ? MediaQueryHelper.height : MediaQueryHelper.height / 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.all(24),
                child: InkWell(
                  borderRadius: BorderRadius.circular(50),
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(width: 1, color: Theme.of(context).colorScheme.primary),
                    ),
                    child: Center(
                      child: Icon(Icons.close, color: Theme.of(context).colorScheme.primary, size: 16),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ClipRRect(
                  clipBehavior: Clip.hardEdge,
                  borderRadius: BorderRadius.circular(20),
                  child: CupertinoDatePicker(
                    minimumDate: minDate ?? DateTime(1900),
                    maximumDate: maxDate,
                    initialDateTime: effectiveInitialDate,
                    mode: CupertinoDatePickerMode.date,
                    dateOrder: DatePickerDateOrder.ymd,
                    onDateTimeChanged: (value) {
                      date = value;
                    },
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(16),
                child: CustomButton(
                  text: tr("confirm"),
                  onTap: onPick ?? () {
                    onChange(date);
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}