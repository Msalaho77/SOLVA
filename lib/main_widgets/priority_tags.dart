import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../helper/styles.dart';
import '../helper/text_styles.dart';

class PriorityTags {
  PriorityTags._();

  static Widget high() {
    return _buildTag(
      text: tr("High"),
      textColor: Styles.ORANGE_COLOR,
      backgroundColor: Styles.ORANGE_COLOR.withOpacity(0.12),
    );
  }

  static Widget late() {
    return _buildTag(
      text: tr("Late"),
      textColor: Styles.ORANGE_COLOR,
      backgroundColor: Styles.ORANGE_COLOR.withOpacity(0.12),
    );
  }

  static Widget medium() {
    return _buildTag(
      text: tr("Medium"),
      textColor: Styles.BLUE_COLOR,
      backgroundColor: Styles.BLUE_COLOR.withOpacity(0.12),
    );
  }

  static Widget low() {
    return _buildTag(
      text: tr("Low"),
      textColor: Colors.green,
      backgroundColor: Colors.green.withOpacity(0.12),
    );
  }

  static Widget complete() {
    return _buildTag(
      text: tr("Complete"),
      textColor: Styles.GREEN_COLOR,
      backgroundColor: Styles.GREEN_COLOR.withOpacity(0.12),
    );
  }

  static Widget early() {
    return _buildTag(
      text: tr("Early"),
      textColor: Colors.amber,
      backgroundColor: Colors.amber.withOpacity(0.12),
    );
  }

  static Widget pending() {
    return _buildTag(
      text: tr("Pending"),
      textColor: Colors.amber,
      backgroundColor: Colors.amber.withOpacity(0.12),
    );
  }

  static Widget pending2() {
    return _buildTag(
      text: tr("Pending"),
      textColor: Color(0xff854D0E),
      backgroundColor: Color(0xffFEF9C3),
    );
  }

  static Widget approved() {
    return _buildTag(
      text: tr("Approved"),
      textColor: Styles.GREEN_COLOR,
      backgroundColor: Styles.GREEN_COLOR.withOpacity(0.12),
    );
  }

  static Widget rejected() {
    return _buildTag(
      text: tr("Rejected"),
      textColor: Colors.red,
      backgroundColor: Colors.red.withOpacity(0.12),
    );
  }

  static Widget absent() {
    return _buildTag(
      text: tr("Absent"),
      textColor: Colors.red.shade800,
      backgroundColor: Colors.red.withOpacity(0.15),
    );
  }

  static Widget onLeave() {
    return _buildTag(
      text: tr("On Leave"),
      textColor: Colors.purple.shade800,
      backgroundColor: Colors.purple.withOpacity(0.15),
    );
  }

  static Widget _buildTag({
    required String text,
    required Color textColor,
    required Color backgroundColor,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        text,
        style: AppTextStyles.w600.copyWith(
          color: textColor,
          fontSize: 12.sp,
        ),
      ),
    );
  }
}