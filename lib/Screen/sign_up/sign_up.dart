import 'package:bawaba_project/App_Colors/app_colors.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Getx_controller/Sign_up_controller/sign_up_controller.dart';
import '../Sign_In/sign_in.dart';
import 'otp_sign_up.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final SignUpController controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset("assets/images/welcome.png", width: 40, height: 40),
                const SizedBox(height: 30),
                Text(
                  "Sign Up",
                  textAlign: TextAlign.left,
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textcolorblack,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Enter your details below to create your account.",
                  textAlign: TextAlign.left,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textcolorblack,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Name",
                  textAlign: TextAlign.left,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 5),
                TextFormField(
                  controller: controller.nameController,
                  decoration: InputDecoration(
                    hintText: 'Enter your name',
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(34),
                      borderSide: BorderSide(color: Colors.blue, width: 1),
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(34),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Phone Number",
                  textAlign: TextAlign.left,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 5),
                TextFormField(
                  controller: controller.numberController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(34),
                      borderSide: BorderSide(color: Colors.blue, width: 1),
                    ),

                    prefixIcon: Container(
                      padding: const EdgeInsets.only(left: 12),
                      child: CountryCodePicker(
                        onChanged: print,
                        initialSelection: 'IN',
                        favorite: ['+91', 'IN'],
                        showCountryOnly: false,
                        showOnlyCountryWhenClosed: false,
                        alignLeft: false,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(34),
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Password",
                  textAlign: TextAlign.left,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: AppColors.darkGrey,
                  ),
                ),
                SizedBox(height: 5),
                TextFormField(
                  controller: controller.passwordController,
                  decoration: InputDecoration(
                    suffix: Icon(
                      Icons.visibility_off,
                      color: AppColors.darkGrey,
                    ),
                    hintText: "* * * * * * *",
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(34),
                      borderSide: BorderSide(color: Colors.blue, width: 1),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(34),
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Obx(
                      () => Checkbox(
                        value: controller.isAccepted.value,
                        activeColor: AppColors.primary,
                        onChanged: controller.toggleCheckbox,
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "I Accept the ",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textcolorblack,
                            ),
                          ),
                          TextSpan(
                            text: "Terms & Conditions",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Obx(
                  () => SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        if (controller.isAccepted.value) {
                          controller.signUp();
                        } else {
                          Get.snackbar(
                            "Terms & Conditions",
                            "Please accept terms and conditions",
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Center(
                        child: controller.isLoading.value
                            ? CircularProgressIndicator()
                            : Text(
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
                ),

                const SizedBox(height: 40),
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        "Or Login With",
                        style: TextStyle(color: AppColors.textcolorblack),
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(31),
                          border: Border.all(
                            color: Colors.black.withOpacity(.2),
                          ),
                        ),
                        child: Image.asset(
                          "assets/images/Google_logo.png",
                          height: 40,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(31),
                          border: Border.all(
                            color: Colors.black.withOpacity(.2),
                          ),
                        ),
                        child: Image.asset(
                          "assets/images/Apple_logo.png",
                          height: 40,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Have an account? ",
                      style: GoogleFonts.nunito(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textcolorblack,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.to(SignIn());
                      },
                      child: Text(
                        "Sign In",
                        style: GoogleFonts.nunito(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
