import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_name_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_password_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_second_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_username_screen.dart';
import 'package:lsm_app/features/onboarding/presentation/onboarding_screen.dart';
import 'package:lsm_app/features/onboarding/presentation/splash_screen.dart';

class AppRouter {
  static GoRouter routers = GoRouter(
    observers: [RouteObserverService()],
    routes: [
      GoRoute(path: "/", builder: (context, state) => SplashScreen()),
      GoRoute(
        path: OnboardingScreen.routeName,
        builder: (context, state) => OnboardingScreen(),
      ),

      //Auth routes
      GoRoute(
        path: RegisterEmailScreen.routeName,
        builder: (context, state) => RegisterEmailScreen(),
      ),
      GoRoute(
        path: RegisterConfirmationScreen.routeName,
        builder: (context, state) => RegisterConfirmationScreen(),
      ),
      GoRoute(
        path: RegisterNameScreen.routeName,
        builder: (context, state) => RegisterNameScreen(),
      ),
      GoRoute(
        path: RegisterPasswordScreen.routeName,
        builder: (context, state) => RegisterPasswordScreen(),
      ),
      GoRoute(
        path: RegisterUsernameScreen.routeName,
        builder: (context, state) => RegisterUsernameScreen(),
      ),
      GoRoute(
        path: LoginScreen.routeName,
        builder: (context, state) => LoginScreen(),
      ),
    ],
  );
}

class RouteObserverService extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    log('Navigated to: ${route.settings.name}', name: "didPush");
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    log('Popped: ${route.settings.name}', name: "didPop");
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    log(
      'Replaced: ${oldRoute?.settings.name} → ${newRoute?.settings.name}',
      name: "didReplace",
    );
  }
}
