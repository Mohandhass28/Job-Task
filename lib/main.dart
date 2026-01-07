import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/core/router/app_routes_config.dart';
import 'package:flutter_application/core/theme/app_theme.dart';
import 'package:flutter_application/firebase_options.dart';
import 'package:get/get.dart';

void main() async {
  debugPrint = (String? message, {int? wrapWidth}) {};
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: AppTheme.darkTheme,
      showSemanticsDebugger: false,
      getPages: RouteManager.pages,
      initialRoute: RouterName.ROOT,
      debugShowCheckedModeBanner: false,
    );
  }
}
