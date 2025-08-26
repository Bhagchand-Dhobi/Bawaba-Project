import 'package:bawaba_project/Getx_controller/SignIn_Controller/sign_in_controller.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../App_Colors/app_colors.dart';
import '../Dashboard/dashboard.dart';
import '../Forgot_Password/forgot_password_screen.dart';
import '../sign_up/sign_up.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final SignInController controller = Get.put(SignInController());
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
                  "Hello, Welcome Back  ",
                  textAlign: TextAlign.left,
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textcolorblack,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Login to your account below",
                  textAlign: TextAlign.left,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textcolorblack,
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
                Obx(
                  () => TextFormField(
                    obscureText: controller.isObscureText.value,
                    controller: controller.passwordController,
                    decoration: InputDecoration(
                      suffix: InkWell(
                        onTap: () {
                          controller.changeObscureText();
                        },
                        child: Icon(
                          controller.isObscureText.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: AppColors.darkGrey,
                        ),
                      ),
                      hintText: "* * * * * * *",
                      hintStyle: TextStyle(fontSize: 20),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(34),
                        borderSide: BorderSide(color: Colors.blue, width: 1),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(34),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 5),
                Row(
                  //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(
                      () => Checkbox(
                        value: controller.isAccepted.value,
                        activeColor: AppColors.primary,
                        onChanged: controller.toggleCheckbox,
                      ),
                    ),
                    Text(
                      "Remember Me",
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textcolorblack,
                      ),
                    ),
                    Spacer(),
                    InkWell(
                      onTap: () {
                        Get.to(ForgotPasswordScreen());
                      },
                      child: Text(
                        "Forgot Password?",
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : () {
                            controller.signIn();
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "Login",
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.background,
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
                const SizedBox(height: 140),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Didn’t have an account?",
                      style: GoogleFonts.nunito(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textcolorblack,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.to(SignUp());
                      },
                      child: Text(
                        "Sign Up",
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
