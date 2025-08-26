import 'dart:convert';
import 'dart:developer';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

import '../../Screen/sign_up/otp_sign_up.dart';

class SignUpController extends GetxController {
  RxBool isAccepted = false.obs;

  void toggleCheckbox(bool? value) {
    isAccepted.value = value ?? false;
  }

  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController numberController = TextEditingController();

  RxBool isLoading = false.obs;
  Future<void> signUp() async {
    isLoading.value = true;
    String url = "http://103.189.173.7:8045/api/auth/send-signup-otp";
    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          "name": nameController.text,
          "mobileNumber": numberController.text,
          "countryCode": "91",
          "password": passwordController.text,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        log("statusCode <><<><><><>><><><><> ${response.statusCode}");
        Get.to(OtpSignUp());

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
