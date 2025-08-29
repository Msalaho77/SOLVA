import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:solva/helper/styles.dart';
import 'package:solva/helper/text_styles.dart';
import 'package:solva/main_models/tab_item.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final List<TabItem> tabItems;
  final ValueChanged<int> onTabChange;

  const CustomBottomNavBar({
    Key? key,
    required this.selectedIndex,
    required this.tabItems,
    required this.onTabChange,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.h),
      child: Container(
        height: 75.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: Styles.WHITE_COLOR,
          borderRadius: BorderRadius.circular(50.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(tabItems.length, (index) {
            final item = tabItems[index];
            final bool isSelected = index == selectedIndex;
            return _buildNavItem(item, isSelected, () => onTabChange(index));
          }),
        ),
      ),
    );
  }

  Widget _buildNavItem(TabItem item, bool isSelected, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.translucent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeIn,
              padding: EdgeInsets.symmetric(
                vertical: 17.h, horizontal: isSelected ? 20.w : 0,
              ),
              decoration: BoxDecoration(
                color: isSelected ? Styles.PRIMARY_COLOR : Colors.transparent,
                borderRadius: BorderRadius.circular(50.r),
              ),
              child: SvgPicture.asset(
                item.iconPath,
                width: 24.w,
                height: 24.h,
                colorFilter: ColorFilter.mode(
                  isSelected ? Styles.WHITE_COLOR : Styles.GREY_COLOR,
                  BlendMode.srcIn,
                ),
              ),
            ),

            if (!isSelected) ...[
              SizedBox(height: 4.h),
              Text(
                item.label,
                style: AppTextStyles.w500.copyWith(
                  fontSize: 10.sp,
                  color: Styles.GREY_COLOR,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ]
          ],
        ),
      ),
    );
  }
}