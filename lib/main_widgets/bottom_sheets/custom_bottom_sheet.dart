import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';

Future<T?> showCustomBottomSheet<T>(
    BuildContext context, {
      required String title,
      required Widget child,
    }) =>
    showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext builderContext) {
        return CustomBottomSheet(
          title: title,
          child: child,
        );
      },
    );

class CustomBottomSheet extends StatelessWidget {
  const CustomBottomSheet({
    required this.title,
    required this.child,
    Key? key,
  }) : super(key: key);

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child:  Container(
          color: Styles.WHITE_COLOR,
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.9,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                color: Styles.PRIMARY_COLOR,
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                child: Row(
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.w500.copyWith(
                        fontSize: 18.sp, color: Styles.WHITE_COLOR,
                      ),
                    ),
                    Spacer(),
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Icon(
                        Icons.close, size: 24,
                        color: Styles.WHITE_COLOR,
                      ),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                    child: child,
                  ),
                ),
              ),
            ],
          ),
        ),
    );
  }
}