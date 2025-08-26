import 'package:bawaba_project/App_Colors/app_colors.dart';
import 'package:bawaba_project/Screen/Sign_In/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../sign_up/sign_up.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 55),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
         children: [
            Align(
              alignment: Alignment.centerLeft,
                child: Image.asset("assets/images/welcome.png",width: 105,height: 174,)),
            SizedBox(height: 30),
            Text(
              "Welcome To Bawaba",
              style: GoogleFonts.openSans(
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: AppColors.textcolorblack,
              ),
            ),
           SizedBox(height: 10,),
           Text("Welcome! Explore services, shop online, and print with ease.",
             style: GoogleFonts.openSans(
               fontSize: 14,
               fontWeight: FontWeight.w400,
               color: AppColors.textcolorblack,
             ),
           ),
           SizedBox(height: 20,),
           SizedBox(
             width: double.infinity,
             height: 48,
             child: ElevatedButton(
               onPressed: () {
                 Get.to((SignUp()));
               },
               style: ElevatedButton.styleFrom(
                 backgroundColor: AppColors.primary,
                 shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(30),
                 ),
               ),
               child: Center(
                 child: Text(
                   "Sign Up",
                   style: GoogleFonts.inter(
                     fontSize: 16,
                     fontWeight: FontWeight.w400,
                     color: AppColors.background,
                   ),
                 ),
               ),
             ),
           ),
           SizedBox(height: 20,),
           SizedBox(
             width: double.infinity,
             height: 48,
             child: ElevatedButton(
               onPressed: () {
                 Get.to(SignIn());
               },
               style: ElevatedButton.styleFrom(
                 backgroundColor: AppColors.background,
                 elevation: 0,
                 side: BorderSide(color: AppColors.primary.withOpacity(.5), width: 1),
                 shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(30),
                 ),
               ),
               child: Center(
                 child: Text(
                   "Sign In",
                   style: GoogleFonts.inter(
                     fontSize: 16,
                     fontWeight: FontWeight.w400,
                     color: AppColors.primary,
                   ),
                 ),
               ),
             ),
           ),
           SizedBox(height: 40,),
           Text("Continue as Guest",
             style: GoogleFonts.openSans(
               fontSize: 16,
               fontWeight: FontWeight.w400,
               color: AppColors.primary,
             ),
           ),
         ],
        ),
      ),
    );
  }
}
