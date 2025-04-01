import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class WrapButton extends StatelessWidget {
  const WrapButton({super.key, required this.title, required this.isSelected});
  final String title;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacings.k12,
        vertical: AppSpacings.k8,
      ),
      decoration: BoxDecoration(
        color:
            isSelected
                ? context.theme.primaryColor
                : context.colorScheme.surface.withOpacity(0.2),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: TextRegular(
        title,
        fontSize: 12.spMax,
        fontWeight: FontWeight.w500,
        color: context.colorScheme.surface,
      ),
    );
  }
}
