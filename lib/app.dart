import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:responsive_lib_comparation_demo/screens/home_screen.dart';
import 'package:responsive_lib_comparation_demo/screens/responsive_media_query.dart';
import 'package:responsive_lib_comparation_demo/screens/responsive_with_framework.dart';
import 'package:responsive_lib_comparation_demo/screens/responsive_with_screen_util.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Responsive UI Comparison',
          debugShowCheckedModeBanner: false,
          builder: (context, child) => ResponsiveBreakpoints.builder(
            child: child!,
            breakpoints: [
              const Breakpoint(start: 0, end: 450, name: MOBILE),
              const Breakpoint(start: 451, end: 800, name: TABLET),
              const Breakpoint(start: 801, end: 1920, name: DESKTOP),
              const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
            ],
          ),
          theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
          home: HomeScreen(),
          routes: {
            '/mediaquery': (context) => ResponsiveWithMediaQuery(),
            '/screenutil': (context) => ResponsiveWithScreenUtil(),
            '/framework': (context) => ResponsiveWithFramework(),
          },
        );
      },
    );
  }
}
