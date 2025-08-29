import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:solva/helper/constants.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';
import 'package:provider/provider.dart';
import '../../helper/theme_provider.dart';

class TextInputField extends StatefulWidget {
  const TextInputField({
    super.key,
    this.onChange,
    this.controller,
    this.inputFormatters = const [],
    this.errorText,
    this.hintText,
    this.initialValue,
    this.labelText,
    this.withBottomPadding = true,
    this.readOnly = false,
    this.hasError = false,
    this.keyboardType,
    this.suffixIcon,
    this.maxLines,
    this.maxLength,
    this.prefixIcon,
    this.onTap,
    this.suffixMaxWidth,
    this.height,
    this.radius,
    this.contentPadding,
    this.padding,
    this.prefixWidth,
    this.color,
    this.borderColor,
    this.enableInteractiveSelection,
    this.width,
    this.autofocus,
    this.suffixMaxHeight,
    this.prefixHeight,
    this.validator,
    this.autoValidateMode,
    this.errorStyle,
    this.textCapitalization = TextCapitalization.none, this.isRequiredAsterisk, this.errorIcon,
    this.labelColor,
    this.hintColor,
    this.textColor,
  });

  final String? hintText;
  final String? labelText;
  final String? errorText;
  final bool hasError;
  final String? initialValue;
  final TextEditingController? controller;
  final Function(String)? onChange;
  final bool withBottomPadding;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextInputType? keyboardType;
  final int? maxLines;
  final int? maxLength;
  final bool? readOnly;
  final bool? isRequiredAsterisk;
  final double? suffixMaxWidth;
  final double? suffixMaxHeight;
  final double? prefixWidth;
  final double? prefixHeight;
  final double? height;
  final double? radius;
  final double? width;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? contentPadding;
  final EdgeInsetsGeometry? padding;
  final List<TextInputFormatter> inputFormatters;
  final Color? color;
  final Color? borderColor;
  final bool? enableInteractiveSelection;
  final bool? autofocus;
  final String? Function(String?)? validator;
  final AutovalidateMode? autoValidateMode;
  final TextCapitalization textCapitalization;
  final TextStyle? errorStyle;
  final Widget? errorIcon;
  final Color? labelColor;
  final Color? hintColor;
  final Color? textColor;

  @override
  State<TextInputField> createState() => _TextInputFieldState();
}

class _TextInputFieldState extends State<TextInputField> {
  bool showText = true;
  String? value;

  _mapSuffixIcon() {
    if(widget.hasError) {
      return Icon(Icons.error_sharp, color: Styles.RED_COLOR);
    } else if (widget.keyboardType == TextInputType.visiblePassword) {
      return GestureDetector(
        child: Padding(
          padding: EdgeInsets.all(11),
          child: SvgPicture.asset(
               showText ?
               Constants.getSvg("eye_hide") : Constants.getSvg("eye_show"),
            colorFilter: ColorFilter.mode(Styles.ACCENT_COLOR, BlendMode.srcIn),
          ),
        ),
        onTap: () => setState(() => showText = !showText),
      );
    } else {
      return widget.suffixIcon;
    }
  }

  @override
  void initState() {
    super.initState();
    value = widget.initialValue;
    showText = widget.keyboardType != TextInputType.visiblePassword;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return Padding(
            padding: widget.padding ?? EdgeInsets.only(bottom: widget.withBottomPadding ? 16.h : 0),
            child: TextFormField(
              textCapitalization: widget.textCapitalization,
              readOnly: widget.readOnly!,
              validator: widget.validator,
              autovalidateMode: widget.autoValidateMode ?? AutovalidateMode.disabled,
              autofocus: widget.autofocus ?? false,
              onTap: widget.onTap,
              controller: widget.controller,
              initialValue: widget.controller != null ? null : widget.initialValue,
              onChanged: (val) {
                setState(() {
                  if (val.isNotEmpty)
                    this.value = val;
                  else
                    this.value = null;
                });
                widget.onChange?.call(val);
              },
              keyboardType: widget.keyboardType ?? TextInputType.text,
              obscureText: !showText,
              inputFormatters: widget.inputFormatters,
              maxLines: widget.maxLines ?? 1,
              style: AppTextStyles.w400.copyWith(color: widget.textColor ?? Styles.WHITE_COLOR, fontSize: 16.sp),
              decoration: InputDecoration(
                labelText: widget.labelText,
                labelStyle: AppTextStyles.w400.copyWith(color: widget.labelColor ?? Styles.WHITE_COLOR.withOpacity(0.7)),
                hintText: widget.hintText,
                hintStyle: AppTextStyles.w400.copyWith(color: widget.hintColor ?? Styles.GREY_TEXT_COLOR),
                prefixIcon: widget.prefixIcon,
                suffixIcon: _mapSuffixIcon(),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.radius ?? 12.r),
                  borderSide: BorderSide(color: widget.borderColor ?? Styles.WHITE_COLOR.withOpacity(0.5)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.radius ?? 12.r),
                  borderSide: BorderSide(color: Styles.ACCENT_COLOR, width: 2),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.radius ?? 12.r),
                  borderSide: BorderSide(color: Styles.RED_COLOR, width: 1.5),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.radius ?? 12.r),
                  borderSide: BorderSide(color: Styles.RED_COLOR, width: 2),
                ),
                errorText: widget.hasError ? widget.errorText : null,
                errorStyle: widget.errorStyle ?? AppTextStyles.w400.copyWith(color: Styles.RED_COLOR, fontSize: 12.sp),
                contentPadding: widget.contentPadding ?? EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                fillColor: widget.color,
                filled: widget.color != null,
              ),
            ),
          );
        }
    );
  }
}