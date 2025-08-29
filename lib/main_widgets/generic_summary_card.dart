import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solva/helper/theme_provider.dart';
import 'package:provider/provider.dart';
import '../../../helper/constants.dart';
import '../../../helper/styles.dart';
import '../../../helper/text_styles.dart';

class GenericSummaryCard extends StatelessWidget {
  final String leadingIconAsset;
  final String title;
  final String primaryInfo;
  final DateTime dateOne;
  final String dateOneLabel;
  final DateTime? dateTwo;
  final String? dateTwoLabel;
  final double amount;
  final String currency;
  final String status;
  final VoidCallback onTap;

  const GenericSummaryCard({
    Key? key,
    required this.leadingIconAsset,
    required this.title,
    required this.primaryInfo,
    required this.dateOne,
    this.dateOneLabel = "Date:",
    this.dateTwo,
    this.dateTwoLabel = "Due Date:",
    required this.amount,
    required this.currency,
    required this.status,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return GestureDetector(
          onTap: onTap,
          child: Container(
            width: 343.w,
            height: 132.h,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: themeProvider.cardThem,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: themeProvider.cardThem, width: 1,),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 1, blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: themeProvider.cardThem,
                  radius: 30.r,
                  child: Image.asset(
                    leadingIconAsset,
                    width: 24.w, height: 24.h,
                  ),
                ),
                SizedBox(width: 8.w,),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.w500.copyWith(
                          fontSize: 10.sp, color: Styles.ACCENT_COLOR,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4.h,),
                      Text(
                        primaryInfo,
                        style: AppTextStyles.w500.copyWith(
                          fontSize: 14.sp, color: themeProvider.cardThem,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4.h,),
                      Row(
                        children: [
                          Image.asset(Constants.getAsset("calendar"), width: 17.w, height: 17.h,),
                          SizedBox(width: 4.w,),
                          Text(
                            tr(dateOneLabel),
                            style: AppTextStyles.w400.copyWith(
                              fontSize: 10.sp, color: themeProvider.cardThem,
                            ),
                          ),
                          Flexible(
                            child: Text(
                              " ${DateFormat("d MMM yyyy").format(dateOne)}",
                              style: AppTextStyles.w500.copyWith(
                                color: themeProvider.cardThem,
                                fontSize: 10.sp,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      if (dateTwo != null && dateTwoLabel != null) ...[
                        SizedBox(height: 3.h,),
                        Row(
                          children: [
                            Image.asset(Constants.getAsset("calendar"), width: 17.w, height: 17.h,),
                            SizedBox(width: 4.w,),
                            Text(
                              tr(dateTwoLabel!),
                              style: AppTextStyles.w400.copyWith(
                                fontSize: 10.sp,
                                color: themeProvider.cardThem,
                              ),
                            ),
                            Flexible(
                              child: Text(
                                " ${DateFormat("d MMM yyyy").format(dateTwo!)}",
                                style: AppTextStyles.w500.copyWith(
                                  color: themeProvider.cardThem,
                                  fontSize: 10.sp,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ] else ...[],
                      if (dateTwo == null) SizedBox(height: (3.h + 17.h + 3.h)),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            amount.toStringAsFixed(2),
                            style: AppTextStyles.w600.copyWith(
                              fontSize: 16.sp, color: themeProvider.cardThem,
                            ),
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            currency,
                            style: AppTextStyles.w600.copyWith(
                              color: themeProvider.cardThem, fontSize: 16.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Spacer(),
                Align(
                  alignment: Alignment.bottomRight,
                  child: _buildStatusIcon(status, themeProvider),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusIcon(String status, ThemeProvider themeProvider) {
    Color backgroundColor;
    IconData icon;
    Color iconColor = Styles.WHITE_COLOR;
    Color shadowColor;

    String lowerStatus = status.toLowerCase();

    if (lowerStatus == "overdue") {
      backgroundColor = Styles.RED_COLOR;
      icon = Icons.access_time_rounded;
      shadowColor = Styles.RED_COLOR.withOpacity(0.4);
    }
    else if (lowerStatus == "draft") {
      backgroundColor = Styles.GREY_COLOR;
      icon = Icons.drafts_outlined;
      shadowColor = Styles.GREY_COLOR.withOpacity(0.4);
    }

    else if (lowerStatus == "paid") {
      backgroundColor = Styles.GREEN_COLOR;
      icon = Icons.check_circle;
      shadowColor = Styles.GREEN_COLOR.withOpacity(0.4);
    }
    else if (lowerStatus == "submitted") {
      backgroundColor = Styles.GREEN_COLOR;
      icon = Icons.check_circle;
      shadowColor = Styles.GREEN_COLOR.withOpacity(0.4);
    }
    else if (lowerStatus == "cancelled") {
      backgroundColor = Styles.DARK_GREY_COLOR;
      icon = Icons.cancel;
      shadowColor = Styles.DARK_GREY_COLOR.withOpacity(0.4);
    }
    else if (lowerStatus == "partly paid") {
      backgroundColor = Styles.ACCENT_COLOR;
      icon = Icons.paid_outlined;
      shadowColor = Styles.ACCENT_COLOR.withOpacity(0.4);
    }
    else {
      backgroundColor = Styles.PRIMARY_COLOR;
      icon = Icons.info_outline;
      shadowColor = Styles.PRIMARY_COLOR.withOpacity(0.4);
    }

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            spreadRadius: 2, blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      width: 20.w,
      height: 20.h,
      child: Center(child: Icon(icon, size: 12.sp, color: iconColor)),
    );
  }
}