import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';
import 'package:solva/helper/theme_provider.dart';
import 'package:provider/provider.dart';

class CustomExpandableWidget extends StatefulWidget {
  final String? title;
  final Widget? child;
  final bool? isExpanded;
  const CustomExpandableWidget({super.key, this.title, this.child, this.isExpanded});

  @override
  State<CustomExpandableWidget> createState() => _CustomExpandableWidgetState();
}

class _CustomExpandableWidgetState extends State<CustomExpandableWidget> {
  bool? isOpened;

  @override
  void initState() {
    isOpened = widget.isExpanded ?? false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
      return Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: themeProvider.cardThem, width: 0.5),
          color: themeProvider.cardThem,
        ),
        child: Column(
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  isOpened = !isOpened!;
                });
              },
              splashColor: Colors.transparent,
              child: Row(
                children: [
                  Text(
                    widget.title ?? "",
                    style: AppTextStyles.w600.copyWith(
                      fontSize: 16,
                      color: themeProvider.cardThem,
                    ),
                  ),
                  Spacer(),
                  SizedBox(width: 16),
                  Icon(isOpened == true ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, color:themeProvider.cardThem)
                ],
              ),
            ),
            if(isOpened == true)...[
              Divider(thickness: 0.5,color: Styles.GREY_TEXT_COLOR,height:19,),
              SizedBox(height: 16.h),
              SizedBox(width: 1.sh, child: widget.child ?? SizedBox()),
            ],
          ],
        ),
      );
      },
    );
  }
}
