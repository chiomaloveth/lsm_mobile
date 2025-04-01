import 'package:flutter/material.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class PrivacyTermsWidget extends StatelessWidget {
  const PrivacyTermsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: AppSpacings.k14,
      children: [
        TextRegular(
          'Privacy policy',
          color: context.colorScheme.onSecondary.withOpacity(0.5),
          fontWeight: FontWeight.w500,
          fontSize: AppSpacings.k14,
        ),
        Container(
          width: AppSpacings.k6,
          height: AppSpacings.k6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.colorScheme.onSecondary.withOpacity(0.5),
          ),
        ),

        TextRegular(
          'Terms of Service',
          color: context.colorScheme.onSecondary.withOpacity(0.5),
          fontWeight: FontWeight.w500,
          fontSize: AppSpacings.k14,
        ),
      ],
    );
  }
}
