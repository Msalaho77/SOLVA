import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solva/helper/constants.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';

enum TaskPriority { high, medium, low, pending, approved, period, duration, durationBlue, approvedBlue }


extension TaskPriorityDetails on TaskPriority {

  Color get iconBackgroundColor {
    switch (this) {
      case TaskPriority.high:
        return Styles.ORANGE_COLOR.withOpacity(0.12);
      case TaskPriority.medium:
      case TaskPriority.approvedBlue:
      case TaskPriority.period:
      case TaskPriority.durationBlue:
        return Styles.BLUE_COLOR.withOpacity(0.12);
      case TaskPriority.low:
        return Colors.green.withOpacity(0.12);
      case TaskPriority.pending:
        return Colors.amber.withOpacity(0.12);
      case TaskPriority.approved:
        return Styles.GREEN_COLOR.withOpacity(0.12);
      case TaskPriority.duration:
        return Colors.purple.withOpacity(0.12);
    }
  }

  Color get iconTintColor {
    switch (this) {
      case TaskPriority.high:
        return Styles.ORANGE_COLOR;
      case TaskPriority.medium:
      case TaskPriority.approvedBlue:
      case TaskPriority.period:
      case TaskPriority.durationBlue:
        return Styles.BLUE_COLOR;
      case TaskPriority.low:
        return Colors.green;
      case TaskPriority.pending:
        return Colors.amber;
      case TaskPriority.approved:
        return Styles.GREEN_COLOR;
      case TaskPriority.duration:
        return Colors.purple;
    }
  }

  String get imagePath {
    switch (this) {
      case TaskPriority.high:
        return Constants.getAsset("error");
      case TaskPriority.period:
        return Constants.getAsset("calendar2");
      case TaskPriority.duration:
      case TaskPriority.durationBlue:
        return Constants.getAsset("watch");
      case TaskPriority.medium:
      case TaskPriority.low:
      case TaskPriority.pending:
      case TaskPriority.approved:
      case TaskPriority.approvedBlue:
        return Constants.getAsset("check");
    }
  }
}

class TaskItemCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final Widget? tag;
  final TaskPriority? priority;
  final bool isCompleted;

  const TaskItemCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.priority,
    this.tag,
    this.onTap,
    this.isCompleted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: Styles.ACCENT_COLOR,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              children: [
                if (priority != null) ...[
                  CircleAvatar(
                    radius: 22.r,
                    backgroundColor: priority!.iconBackgroundColor,
                    child: Image.asset(
                      priority!.imagePath,
                      width: 20.w,
                      height: 20.h,
                      color: priority!.iconTintColor,
                    ),
                  ),
                  SizedBox(width: 12.w),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.w500.copyWith(
                          fontSize: 12.sp,
                          color: isCompleted ? Colors.grey.shade600 : Styles.BLACK_COLOR,
                          decoration: isCompleted ? TextDecoration.lineThrough : null,
                          decorationColor: Colors.grey.shade600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        subtitle,
                        style: AppTextStyles.w400.copyWith(
                            fontSize: 11.sp, color: Colors.grey.shade600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (tag != null) ...[
                  SizedBox(width: 12.w),
                  tag!,
                ],
              ],
            ),
          ),
        ),
        SizedBox(height: 10.h),
      ],
    );
  }
}