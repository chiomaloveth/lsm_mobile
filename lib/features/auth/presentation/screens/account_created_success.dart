import 'package:flutter/material.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';

class AccountCreatedSuccessScreen extends StatelessWidget {
  const AccountCreatedSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            Spacer(flex: 2,),
            TextHeader('Welcome to LSM'),
            TextRegular('Thank you for signing up! You’ve just taken the first step toward a supportive and uplifting community',
            color: context.colorScheme.onSecondary.withOpacity(0.5),),
            Spacer(),
            CustomButton(title: '', onTap: () {},),
          ],
        ),
      ),
    );
  }
}
