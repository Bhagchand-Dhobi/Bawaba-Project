import 'package:bawaba_project/Local_keys_and_service/local_service.dart';
import 'package:bawaba_project/Screen/Sign_In/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../App_Colors/app_colors.dart';
import '../Common_App_Bar/common_app_bar.dart';
import 'change_password.dart';
import 'edit_profile.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(title: "Profile"),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage(
                            "assets/images/profile_image.png",
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Fayrouz Ahmed',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: AppColors.textcolorblack,
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Image.asset(
                              'assets/images/credit_image.png',
                              width: 11,
                              height: 13,
                              color: AppColors.ambarcolor,
                            ),
                            SizedBox(width: 4),
                            Text(
                              '80 Credits',
                              style: GoogleFonts.openSans(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.ambarcolor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Spacer(),
                    InkWell(
                      onTap: (){
                        Get.to(EditProfile());
                      },
                      child: Image.asset(
                        'assets/images/profile_edit.png',
                        width: 40,
                        height: 40,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                InkWell(
                  onTap: (){
                    Get.to(ChangePassword());
                  },
                  child: CommonDrawerWidget(
                    text: 'Chnage Password',
                    image: 'assets/images/Profile_Change_Password.png',
                  ),
                ),
                CommonDrawerWidget(
                  text: 'My Services Requests',
                  image: 'assets/images/Profile_My_service.png',
                ),
                CommonDrawerWidget(
                  text: 'My Orders',
                  image: 'assets/images/Profile_My_order.png',
                ),
                CommonDrawerWidget(
                  text: 'My Favorites',
                  image: 'assets/images/Profile_My_Favorite.png',
                ),
                CommonDrawerWidget(
                  text: 'My Addresses',
                  image: 'assets/images/Profile_Location.png',
                ),
                Text(
                  "Settings",
                  style: GoogleFonts.openSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 15),
                CommonDrawerWidget(
                  text: 'Language',
                  image: 'assets/images/Profile_language.png',
                ),
                CommonDrawerWidget(
                  text: 'Privacy Policy',
                  image: 'assets/images/Profile_Privacy.png',
                ),
                CommonDrawerWidget(
                  text: 'Terms & Conditions',
                  image: 'assets/images/Profile_Terms.png',
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 10),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.lightgrayicon,
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        'assets/images/Profile_My_logout.png',
                        width: 24,
                        height: 24,
                      ),
                    ),
                    SizedBox(width: 16),
                    GestureDetector(
                      onTap: (){
                        LocalService.instance.clearAllData();
                        Get.offAll(SignIn());
                      },
                      child: Text(
                        'Logout',
                        style: GoogleFonts.openSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.lightred,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 10),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.lightgrayicon,
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        'assets/images/Profile_My_delete.png',
                        width: 24,
                        height: 24,
                      ),
                    ),
                    SizedBox(width: 16),
                    Text(
                      'Delete Account',
                      style: GoogleFonts.openSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColors.lightred,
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

class CommonDrawerWidget extends StatelessWidget {
  final String image;
  final String text;
  const CommonDrawerWidget({
    super.key,
    required this.image,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 10),
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.lightgrayicon,
            shape: BoxShape.circle,
          ),
          child: Image.asset(
            image,
            width: 24,
            height: 24,
            color: AppColors.textcolorblack,
          ),
        ),
        SizedBox(width: 16),
        Text(
          text,
          style: GoogleFonts.openSans(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppColors.textcolorblack,
          ),
        ),
        Spacer(),
        Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: AppColors.textcolorblack,
        ),
      ],
    );
  }
}
