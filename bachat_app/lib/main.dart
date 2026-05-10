import 'package:bachat_app/config/env/app_environment.dart';
import 'package:bachat_app/config/theme/app_theme.dart';
import 'package:bachat_app/core/di/injection.dart';
import 'package:bachat_app/routes/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  AppEnvironment.configure(Environment.dev);
  await configureDependencies();

  runApp(const BachatApp());
}

class BachatApp extends StatelessWidget {
  const BachatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp.router(
          title: AppEnvironment.current.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.system,
          routerConfig: AppRouter.router,
        );
      },
    );
  }
}
