// ignore_for_file: deprecated_member_use

import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:lsm_app/core/constants/colors.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

enum SnackBarType { success, error }

void showCustomSnackBar(
  BuildContext context, {
  required String message,
  SnackBarType type = SnackBarType.error,
  String? title,
  Duration duration = const Duration(seconds: 3),
}) {
  final Color backgroundColor;
  final Color textColor;
  final IconData icon;

  switch (type) {
    case SnackBarType.success:
      backgroundColor = context.colorScheme.primary;
      textColor = AppColors.kWhite;
      icon = Icons.check_circle_outline;
      break;
    case SnackBarType.error:
      backgroundColor = AppColors.kRed;
      textColor = AppColors.kWhite;
      icon = Icons.error_outline;
      break;
  }

  Flushbar(
    title: title,
    message: message,
    icon: Icon(icon, size: 28.0, color: textColor),
    flushbarPosition: FlushbarPosition.TOP,
    flushbarStyle: FlushbarStyle.FLOATING,
    reverseAnimationCurve: Curves.easeOut,
    forwardAnimationCurve: Curves.easeIn,
    backgroundColor: backgroundColor,
    boxShadows: [
      BoxShadow(
        color: backgroundColor.withOpacity(0.3),
        offset: const Offset(0.0, 2.0),
        blurRadius: 3.0,
      ),
    ],
    isDismissible: true,
    duration: duration,
    showProgressIndicator: false,
    progressIndicatorBackgroundColor: backgroundColor.withOpacity(0.3),
    titleText:
        title != null ? TextBold(title, fontSize: 16, color: textColor) : null,
    messageText: TextRegular(message, fontSize: 14, color: textColor),
  ).show(context);
}
