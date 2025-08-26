import 'dart:async';

import 'package:bawaba_project/App_Colors/app_colors.dart';
import 'package:bawaba_project/Local_keys_and_service/local_keys.dart';
import 'package:bawaba_project/Local_keys_and_service/local_service.dart';
import 'package:bawaba_project/Screen/Dashboard/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../onboarding/onboarding.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      String token = LocalService.instance.getData(LocalKeys.instance.accessToken) ?? "";
       Get.to(token.isNotEmpty ? DashBoardScreen()  :Onboarding());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/splash.png", width: 93, height: 155),
            SizedBox(height: 5),
            Text(
              "BAWABA",
              style: GoogleFonts.openSans(
                fontWeight: FontWeight.w600,
                fontSize: 30,
                color: AppColors.background,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "Opening Your World of Services",
              style: GoogleFonts.openSans(
                fontWeight: FontWeight.w400,
                fontSize: 16,
                color: AppColors.background,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
