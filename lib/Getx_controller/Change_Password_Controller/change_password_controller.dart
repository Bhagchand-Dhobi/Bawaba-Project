import 'dart:convert';
import 'dart:developer';
import 'package:bawaba_project/Local_keys_and_service/local_keys.dart';
import 'package:bawaba_project/Local_keys_and_service/local_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

import '../../Screen/Forgot_Password/password_successful.dart';

class ChangePasswordController extends GetxController {
  RxBool isAccepted = false.obs;

  void toggleCheckbox(bool? value) {
    isAccepted.value = value ?? false;
  }

  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();


  RxBool isLoading = false.obs;
  Future<void> changePassword() async {
    isLoading.value = true;
    String url = "http://103.189.173.7:8045/api/auth/change-password";
    String token = LocalService.instance.getData(LocalKeys.instance.accessToken);
    final Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          "old_password	": oldPasswordController.text,
          "new_password	": confirmPasswordController.text,
        },
        headers: headers
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        log("statusCode <><<><><><>><><><><> ${response.statusCode}");

        var data = jsonDecode(response.body);
        Get.snackbar("Success", data['message']);
        Get.back();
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
