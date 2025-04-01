import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/images.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/onboarding/presentation/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const routeName = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 2), () {
      context.go(OnboardingScreen.routeName);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: context.deviceHeight,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment(0, 0.008),
            colors: [
              context.colorScheme.primary.withOpacity(0.3),
              context.colorScheme.surface,
            ],
          ),
        ),
        child: Center(
          child: Image.asset(
            AppImage.kLSMLogo,
            height: 0.15.sh,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
