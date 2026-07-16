import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/bindings/initial_binding.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/app_theme.dart';

void main() async {
  // Ensure framework services are initialised
  WidgetsFlutterBinding.ensureInitialized();

  // Async load SharedPreferences before starting GetX dependency injection
  final prefs = await SharedPreferences.getInstance();
  Get.put<SharedPreferences>(prefs, permanent: true);

  runApp(const StarHotelsApp());
}

class StarHotelsApp extends StatelessWidget {
  const StarHotelsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // ScreenUtilInit enables responsive layouts for small/large mobile displays and tablets
    return ScreenUtilInit(
      designSize: const Size(360, 760),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'StarHotels',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          initialRoute: AppPages.INITIAL,
          initialBinding: InitialBinding(),
          getPages: AppPages.routes,
          defaultTransition: Transition.rightToLeft,
        );
      },
    );
  }
}
