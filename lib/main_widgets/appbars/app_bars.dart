import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';
import 'package:solva/navigation/custom_navigation.dart';

class AppBars {

  static PreferredSizeWidget titledAppBar({
    PreferredSizeWidget? bottom,
    Widget? titleWidget,
    String? title,
    double? elevation,
    Color? color,
    Color? backgroundColor,
    Color? titleColor,
    bool? back = true,
    VoidCallback? onBack,
    Widget? leading,
    List<Widget>? actions,
    Widget? image,
    Widget? avatar,
  }) {
    return AppBar(
      backgroundColor: backgroundColor ?? Styles.DARK_GREY_COLOR,
      elevation: elevation ?? 0,
      centerTitle: false,
      surfaceTintColor: Styles.TRANSPARENT_COLOR,
      titleSpacing: back == true ? 0 : 16,
      title: titleWidget ?? Text(
        title ?? "",
        style: AppTextStyles.w400.copyWith(fontSize: 20.sp, color: Styles.WHITE_COLOR),
      ),
      iconTheme: IconThemeData(color: titleColor ?? Styles.WHITE_COLOR),
      leading: back == true ? leading ?? IconButton(
        highlightColor: Colors.transparent,
        onPressed: () {
          if (onBack != null) {onBack();} else {CustomNavigator.pop();}},
                icon: Icon(
                  Icons.arrow_back_ios_new,
                  color: Styles.ACCENT_COLOR,
                  size: 18,),) : null,
      actions: [
        if (image != null) image,
        if (avatar != null)
          Padding(padding:EdgeInsets.all(8), child: avatar,), ...?actions,
      ],
      bottom: bottom,
    );
  }
  static largeAppBar({String? title, double? height, double? leadingWidth, Widget? titleWidget, Color? color, bool? back = true, VoidCallback? onBack, List<Widget>? actions}) {
    return AppBar(
      elevation: 0,
      toolbarHeight: height ?? 141.h,
      centerTitle: false,
      titleSpacing: 16,
      leadingWidth: leadingWidth,
      title: titleWidget ?? Text(
        title ?? "",
        textAlign: TextAlign.left,
        style: AppTextStyles.w500.copyWith(fontSize: 16, color: Styles.WHITE_COLOR),
      ),
      actions: actions,
    );
  }
  static authAppBar({String? title, double? elevation, Color? color, bool? back, VoidCallback? onBack, List<Widget>? actions}) {
    return AppBar(
      elevation: elevation ?? 0,
      centerTitle: true,
      backgroundColor: color ?? Styles.WHITE_COLOR,
      title: Text(
        title ?? "",
        textAlign: TextAlign.center,
        style: AppTextStyles.w700.copyWith(fontSize: 14, color: Styles.BLACK_COLOR),
      ),
      leading: IconButton(
        onPressed: () => CustomNavigator.pop(),
        icon: Icon(Icons.arrow_back_ios_new),
      ),
      actions: actions,
    );
  }
}