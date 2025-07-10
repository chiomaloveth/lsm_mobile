import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/utils/routers.dart';
import 'package:lsm_app/shared/styles/theme_data.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        builder:
            (BuildContext context, child) => MaterialApp.router(
              title: 'LSM',
              debugShowCheckedModeBanner: false,
              theme: AppThemeData.lightTheme(),
              routerConfig: AppRouter.routers,
              builder: EasyLoading.init(),
            ),
      ),
    );
  }
}
