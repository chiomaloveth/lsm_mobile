import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class PinInputField extends StatelessWidget {
  const PinInputField({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start ,
      children: [
        TextRegular(
          'Enter confirmation code',
            fontWeight: FontWeight.w500,        ),
        4.verticalSpace,
        PinCodeTextField(
          length: 5,
          obscureText: false,
          animationType: AnimationType.fade,
          pinTheme: PinTheme(
            shape: PinCodeFieldShape.box,
            borderRadius: BorderRadius.circular(5),
            fieldHeight: 45.h,
            fieldWidth: 60.w,
            // activeFillColor: Colors.white,
            inactiveColor: Colors.transparent,
            inactiveFillColor: context.colorScheme.onSecondary.withOpacity(0.08),
          ),
          animationDuration: Duration(milliseconds: 300),
          // backgroundColor: Colors.blue.shade50,
          enableActiveFill: true,
          // errorAnimationController: errorController,
          // controller: textEditingController,
          onCompleted: (v) {
            print("Completed");
          },
          onChanged: (value) {
            // print(value);
            // setState(() {
            //   currentText = value;
            // });
          },
          beforeTextPaste: (text) {
            print("Allowing to paste $text");
            //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
            //but you can show anything you want here, like your pop up saying wrong paste format or etc
            return true;
          }, appContext: context,
        ),
      ],
    );
  }
}
