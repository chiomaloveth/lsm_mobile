// ignore_for_file: use_build_context_synchronously

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:lsm_app/core/constants/images.dart';
import 'package:lsm_app/core/injection/injection.dart';
import 'package:lsm_app/core/local_repository/local_storage.dart';
import 'package:lsm_app/core/local_repository/storage_keys.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:lsm_app/features/onboarding/presentation/onboarding_screen.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  static const routeName = '/';

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      // final auth = ref.watch(authProvider);

      Logger().w('start getting user data');
      await ref.read(authProvider.notifier).getUserData();
      Logger().w('User data: ${ref.read(authProvider).userData}');
      final userData = await sl<LocalStorage>().getObject(
        key: StorageKeys.userDetails,
      );
      final token = await sl<LocalStorage>().getString(
        key: StorageKeys.authToken,
      );
      Future.delayed(Duration(seconds: 2), () {
        if (userData == null || token == null) {
          context.go(OnboardingScreen.routeName);
        } else {
          context.go(DashboardScreen.routeName);
        }
      });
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
