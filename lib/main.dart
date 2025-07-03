// import 'package:assest_managment/core/utils/shared_prefs.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_navigation/src/root/get_material_app.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import 'core/bindings/global_bindings.dart';
// import 'core/routing/router.dart';
// import 'core/routing/routes.dart';
//
//
// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//
//   await SharedPreference.init();
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: const Size(393, 852),
//       minTextAdapt: true,
//       splitScreenMode: true,
//       child: GetMaterialApp(
//         theme: appTheme,
//         debugShowCheckedModeBanner: false,
//         getPages: getPages,
//         initialRoute: SharedPreference.accessToken().isNotEmpty || SharedPreference.refreshToken().isNotEmpty
//             ? Routes.home : Routes.loginViewRoute,
//         initialBinding: InitialBindings(),
//
//       ),
//     );
//   }
// }
// final ThemeData appTheme = ThemeData(
//   useMaterial3: true,
//   primarySwatch: Colors.blue,
//   scaffoldBackgroundColor: const Color(0xFFF5F8FA),
//   appBarTheme: const AppBarTheme(
//     backgroundColor: Colors.white,
//     foregroundColor: Colors.black87,
//     elevation: 1,
//     titleTextStyle: TextStyle(
//       color: Colors.black87,
//       fontSize: 18,
//       fontWeight: FontWeight.w600,
//     ),
//     iconTheme: IconThemeData(color: Colors.blue),
//   ),
//   // elevatedButtonTheme: ElevatedButtonThemeData(
//   //   style: ElevatedButton.styleFrom(
//   //     foregroundColor: Colors.white,
//   //     backgroundColor: Colors.blue.shade600,
//   //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px8)),
//   //     textStyle: const TextStyle(fontWeight: FontWeight.w500),
//   //   ),
//   // ),
//   floatingActionButtonTheme: FloatingActionButtonThemeData(
//     backgroundColor: Colors.blue.shade600,
//     foregroundColor: Colors.white,
//   ),
// );

import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/bindings/global_bindings.dart';
import 'core/routing/router.dart';
import 'core/routing/routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreference.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isLoggedIn = SharedPreference.accessToken().isNotEmpty ||
        SharedPreference.refreshToken().isNotEmpty;
    final String userRole = SharedPreference.getUserRole();

    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      child: GetMaterialApp(
        theme: appTheme,
        debugShowCheckedModeBanner: false,
        getPages: getPages,
        initialRoute: isLoggedIn
            ? (userRole == "USER" ? Routes.profile : Routes.home)
            : Routes.loginViewRoute,
        initialBinding: InitialBindings(),
      ),
    );
  }
}

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  primarySwatch: Colors.blue,
  scaffoldBackgroundColor: const Color(0xFFF5F8FA),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: Colors.black87,
    elevation: 1,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Colors.black87,
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
    iconTheme: IconThemeData(color: Colors.blue),
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Colors.blue.shade600,
    foregroundColor: Colors.white,
  ),
);
