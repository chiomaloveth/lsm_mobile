// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:logger/logger.dart';

class BottomButton extends StatelessWidget {
  const BottomButton({super.key, required this.icon, this.onTap});

  final Widget icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      width: 35,
      height: 35,
      child: icon,
    ).onTap(onTap: onTap);
  }
}

class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.items,
    this.onTap,
  });

  final int currentIndex;
  final Function(int)? onTap;
  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.deviceWidth,
      height: 60,
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: BorderRadius.circular(50.r),
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.onSecondary.withOpacity(0.2),
            blurRadius: 1,
            offset: const Offset(0, 0.5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children:
            items
                .map(
                  (item) => Container(
                    padding: EdgeInsets.symmetric(
                      vertical: 8.h,
                      horizontal: 4.w,
                    ),
                    decoration: BoxDecoration(
                      color:
                          currentIndex == items.indexOf(item)
                              ? context.colorScheme.primary.withOpacity(0.2)
                              : Colors.transparent,
                      // shape: BoxShape.circle,
                      borderRadius: BorderRadius.circular(60.r),
                    ),
                    child: item,
                  ).onTap(
                    onTap: () {
                      onTap?.call(items.indexOf(item));
                      Logger().d("index: ${items.indexOf(item)}");
                    },
                  ),
                )
                .toList(),
      ).padSymmetric(vertical: 6.w),
    ).padSymmetric(horizontal: 16.w).padOnly(bottom: 20.w);
  }
}
