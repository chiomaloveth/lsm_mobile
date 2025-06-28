import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/constants/colors.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Function()? onTap;
  final double? width;
  final double? height;
  final double? radius;
  final Color? bgColor;
  final Color? textColor;
  final bool? isDisabledBorder;
  final bool activeButton;
  final bool loadState;
  const CustomButton({
    super.key,
    required this.title,
    this.onTap,
    this.bgColor,
    this.textColor,
    this.isDisabledBorder = true,
    this.width,
    this.height,
    this.radius,
    this.activeButton = true,
    this.loadState = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 344.w,
      height: height ?? 40.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border:
            isDisabledBorder == true
                ? null
                : Border.all(width: 1.w, color: context.colorScheme.surfaceDim),
        borderRadius: BorderRadius.circular(radius ?? 10.r),
        color:
            activeButton
                ? bgColor ?? context.colorScheme.primary
                : context.colorScheme.primary.withOpacity(0.7),
      ),
      child:
          loadState
              ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator.adaptive(
                  backgroundColor: AppColors.kWhite,
                ),
              )
              : TextRegular(
                title,
                fontSize: 14.spMax,
                fontWeight: FontWeight.w500,
                color: textColor ?? context.colorScheme.surface,
              ),
    ).onTap(
      onTap:
          activeButton
              ? () {
                FocusScope.of(context).unfocus();
                onTap?.call();
              }
              : () {},
    );
  }
}
