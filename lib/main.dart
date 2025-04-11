import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/bindings/global_bindings.dart';
import 'core/routing/router.dart';
import 'core/routing/routes.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await PreferenceManager.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        getPages: getPages,
        initialRoute: Routes.home,
        initialBinding: InitialBindings(),
      ),
    );
  }
}