import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class GoogleButton extends StatelessWidget {
  const GoogleButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 344.w,
      height: 40.h,
      alignment: Alignment.center,

      decoration: BoxDecoration(
        border: Border.all(
          width: 1.w,
          color: context.colorScheme.onSecondary.withOpacity(0.1),
        ),
        borderRadius: BorderRadius.circular(10.r),
        color: context.colorScheme.surface,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: AppSpacings.k8,
        children: [
          SvgPicture.asset(
            AppSvgs.kGoogleIcon,
            width: AppSpacings.k30,
            fit: BoxFit.cover,
          ),
          TextRegular(
            'Continue with Google',
            fontSize: 14.spMax,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    ).onTap(onTap: onTap);
  }
}
