import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:solva/helper/theme_provider.dart';
import 'package:provider/provider.dart';

class CustomContainerBlock extends StatefulWidget {
  const CustomContainerBlock({
    Key? key,
    required this.SVGUrl,
    required this.text,
    required this.onTap,
    required this.index,
    this.withBottomPadding = true,
  }) : super(key: key);

  final String SVGUrl;
  final String text;
  final Function(int) onTap;
  final int index;
  final bool withBottomPadding;

  @override
  State<CustomContainerBlock> createState() => _CustomContainerBlockState();
}

class _CustomContainerBlockState extends State<CustomContainerBlock> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Column(
        children: [
          InkWell(
            onTap: () {widget.onTap(widget.index);},
            onTapDown: (details) {setState(() {_isPressed = true;});},
            onTapUp: (details) {setState(() {_isPressed = false;});},
            onTapCancel: () {setState(() {_isPressed = false;});},
            borderRadius: BorderRadius.circular(10),
            child: AnimatedContainer(
              duration: Duration(milliseconds: 200),
              width: 343.w, height: 86.h,
              decoration: BoxDecoration(
                color: _isPressed ?themeProvider.cardThem: themeProvider.cardThem,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: _isPressed ? themeProvider.cardThem:themeProvider.cardThem,
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(padding: EdgeInsets.all(12.w),),
                  SvgPicture.asset(widget.SVGUrl),
                  SizedBox(width: 10.w),
                  Text(
                    widget.text,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: themeProvider.cardThem,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (widget.withBottomPadding) SizedBox(height: 16.h),
        ],
      );
      },
    );
  }
}