import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:solva/helper/constants.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';

enum UserRole { teacher, student }

class UserRoleSelector extends StatefulWidget {
  final Function(UserRole) onRoleChanged;

  const UserRoleSelector({super.key, required this.onRoleChanged});

  @override
  State<UserRoleSelector> createState() => _UserRoleSelectorState();
}

class _UserRoleSelectorState extends State<UserRoleSelector> {
  UserRole _selectedRole = UserRole.student;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tr("I am a"),
          style: AppTextStyles.w500.copyWith(color: Styles.WHITE_COLOR, fontSize: 16.sp),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            _buildRoleOption(
              label: tr("Student"),
              role: UserRole.student,
              svgPath: Constants.getSvg("student"),
            ),
            SizedBox(width: 16.w),
            _buildRoleOption(
              label: tr("Teacher"),
              role: UserRole.teacher,
              svgPath: Constants.getSvg("teacher"),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRoleOption({required String label, required UserRole role, required String svgPath}) {
    final bool isSelected = _selectedRole == role;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedRole = role;
          });
          widget.onRoleChanged(_selectedRole);
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: 16.h),
          decoration: BoxDecoration(
            color: isSelected ? Styles.ACCENT_COLOR : Styles.TRANSPARENT_COLOR,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: isSelected ? Styles.ACCENT_COLOR : Styles.WHITE_COLOR.withOpacity(0.5),
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                svgPath,
                width: 22.w,
                height: 22.h,
                colorFilter: ColorFilter.mode(
                  isSelected ? Styles.PRIMARY_COLOR : Styles.ACCENT_COLOR,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                label,
                style: AppTextStyles.w600.copyWith(
                  color: isSelected ? Styles.PRIMARY_COLOR : Styles.WHITE_COLOR,
                  fontSize: 16.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}