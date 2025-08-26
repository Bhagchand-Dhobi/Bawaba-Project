import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../Screen/Forgot_Password/enter_new_password.dart';
import '../../Screen/sign_up/sign_up_welcome.dart';

class OtpForgotPasswordController extends GetxController {
  var otpCode = ''.obs;

  bool get isOtpValid => otpCode.value.isNotEmpty;
  void updateOtp(String code) {
    otpCode.value = code;
  }
  TextEditingController otpController = TextEditingController();
  TextEditingController numberController = TextEditingController();


  RxBool isLoading = false.obs;
  Future<void> otpForgotPassword({required String number}) async {
    isLoading.value = true;
    String url = "http://103.189.173.7:8045/api/auth/verify-otp";
    print("phone<><<><><><><><><><><><><>${number}");
    print("phone<><<><><><><><><><><><><>${otpCode.value}");
    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          "mobileNumber": number,
          "countryCode": "91",
          "otp": otpCode.value,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        log("statusCode <><<><><><>><><><><> ${response.statusCode}");
        Get.to(EnterNewPassword());

        var data = jsonDecode(response.body);
        Get.snackbar("Otp", data['message']);
        log("Api Data <><<><><><>><><><><> $data");
      } else {
        log("statusCode <><<><><><>><><><><> ${response.statusCode}");
        var data = jsonDecode(response.body);
        Get.snackbar("Otp", data['message']);
      }
    } catch (e, stackTrace) {
      log("\nSignUp Error<><><><><><><><>$e");
      log("\nSignUp stackTrace<><><><><><><><>$stackTrace");
    } finally {
      isLoading.value = false;
    }
  }
}
