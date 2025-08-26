import 'package:bawaba_project/Screen/onboarding/onboarding.dart';
import 'package:bawaba_project/Screen/splash/splash.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'Local_keys_and_service/local_service.dart';
import 'Screen/Profile/edit_profile.dart';
import 'Screen/Profile/profile.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalService.instance.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(),
      home: Splash(),
    );
  }
}
