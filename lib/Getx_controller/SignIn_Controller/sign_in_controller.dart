
import 'dart:convert';
import 'dart:developer';
import 'package:bawaba_project/Local_keys_and_service/local_keys.dart';
import 'package:bawaba_project/Local_keys_and_service/local_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

import '../../Screen/Dashboard/dashboard.dart';

class SignInController extends GetxController {

  RxBool isObscureText = true.obs;
  changeObscureText(){
    isObscureText.value = !isObscureText.value;
  }


  RxBool isAccepted = false.obs;

  void toggleCheckbox(bool? value) {
    isAccepted.value = value ?? false;
  }

  TextEditingController passwordController = TextEditingController();
  TextEditingController numberController = TextEditingController();

  RxBool isLoading = false.obs;
  Future<void> signIn() async {
    isLoading.value = true;
    String url = "http://103.189.173.7:8045/api/auth/login";
    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          "mobileNumber": numberController.text,
          "countryCode": "91",
          "password": passwordController.text,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        log("statusCode <><<><><><>><><><><> ${response.statusCode}");
        Get.to(DashBoardScreen());
        var data = jsonDecode(response.body);
        print("token---------------------------------------${data['data']['token']}");
        LocalService.instance.setData(LocalKeys.instance.accessToken, data['data']['token']);
        Get.snackbar("Login", data['message']);
        log("Api Data <><<><><><>><><><><> $data");
      } else {
        log("statusCode <><<><><><>><><><><> ${response.statusCode}");
        var data = jsonDecode(response.body);
        Get.snackbar("Login", data['message']);
      }
    } catch (e, stackTrace) {
      log("\nSignUp Error<><><><><><><><>$e");
      log("\nSignUp stackTrace<><><><><><><><>$stackTrace");
    } finally {
      isLoading.value = false;
    }
  }
}
