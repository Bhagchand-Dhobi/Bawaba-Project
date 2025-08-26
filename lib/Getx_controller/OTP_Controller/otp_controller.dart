import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../Screen/sign_up/sign_up_welcome.dart';

class OtpController extends GetxController {
  var otpCode = ''.obs;

  bool get isOtpValid => otpCode.value.isNotEmpty;

  void updateOtp(String code) {
    otpCode.value = code;
  }
  TextEditingController otpController = TextEditingController();

  RxBool isLoading = false.obs;
  Future<void> otpSignUp({required String number}) async {
    isLoading.value = true;
    String url = "http://103.189.173.7:8045/api/auth/verify-signup-otp";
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
        Get.to(SignUpWelcome());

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
