import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../App_Colors/app_colors.dart';
import '../../Getx_controller/Forgot_Password_Controller/forgot_password_controller.dart';
import '../../Getx_controller/OTP_Controller/otp_controller.dart';
import '../../Getx_controller/Otp_forgot_password_controller/otp_forgot_password_controller.dart';
import 'enter_new_password.dart';

class OtpForgotPassword extends StatefulWidget {
  const OtpForgotPassword({super.key});

  @override
  State<OtpForgotPassword> createState() => _OtpForgotPasswordState();
}

class _OtpForgotPasswordState extends State<OtpForgotPassword> {
  OtpForgotPasswordController otpController = Get.put(OtpForgotPasswordController());
  final ForgotPasswordController controller  = Get.find();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: InkWell(
          onTap: (){
            Get.back();
          },
            child: Icon(Icons.arrow_back_ios_new)),
        backgroundColor: AppColors.background,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Enter Verification Code",
                style: GoogleFonts.openSans(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textcolorblack,
                ),
              ),
            ),
            SizedBox(height: 5,),
            Text(
              "We have sent a code verification to your phone number  +91 ${controller.numberController.text}",
              style: GoogleFonts.openSans(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 40,),
            OtpTextField(
              numberOfFields: 5,
              fieldWidth: 65,
              borderColor: AppColors.darkGrey,
              focusedBorderColor: AppColors.primary,
              onCodeChanged: (String code) {
                otpController.updateOtp(code);
              },
              onSubmit: (String verificationCode) {
                otpController.updateOtp(verificationCode);
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text("Verification Code"),
                      content: Text('Code entered is $verificationCode'),
                    );
                  },
                );
              },
            ),
            SizedBox(height: 40,),
            Obx(() {
              bool isValid = otpController.isOtpValid;
              return SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    if (otpController.isOtpValid) {
                      otpController.otpForgotPassword(number: controller.numberController.text);
                    } else {
                      Get.snackbar("Error", "Please enter valid OTP");
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isValid ? AppColors.primary : AppColors.lightgrey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Verify",
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColors.background,
                      ),
                    ),
                  ),
                ),
              );
            }),

          ],
        ),
      ),
    );
  }
}
