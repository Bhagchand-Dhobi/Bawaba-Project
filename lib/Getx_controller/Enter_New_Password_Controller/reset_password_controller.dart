import 'dart:convert';
import 'dart:developer';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

import '../../Screen/Forgot_Password/password_successful.dart';

class ResetPasswordController extends GetxController {
  RxBool isAccepted = false.obs;

  void toggleCheckbox(bool? value) {
    isAccepted.value = value ?? false;
  }

  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();


  RxBool isLoading = false.obs;
  Future<void> enterNewPassword() async {
    isLoading.value = true;
    String url = "http://103.189.173.7:8045/api/auth/reset-password";
    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          "password": passwordController.text,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        log("statusCode <><<><><><>><><><><> ${response.statusCode}");
        Get.to(PasswordSuccessful());

        var data = jsonDecode(response.body);
        Get.snackbar("Success", data['message']);
        log("Api Data <><<><><><>><><><><> $data");
      } else {
        log("statusCode <><<><><><>><><><><> ${response.statusCode}");
        var data = jsonDecode(response.body);
        Get.snackbar("Error", data['message']);
      }
    } catch (e, stackTrace) {
      log("\nSignUp Error<><><><><><><><>$e");
      log("\nSignUp stackTrace<><><><><><><><>$stackTrace");
    } finally {
      isLoading.value = false;
    }
  }

}
