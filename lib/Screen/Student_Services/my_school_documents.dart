import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../App_Colors/app_colors.dart';

class MySchoolDocuments extends StatefulWidget {
  const MySchoolDocuments({super.key});

  @override
  State<MySchoolDocuments> createState() => _MySchoolDocumentsState();
}

class _MySchoolDocumentsState extends State<MySchoolDocuments> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        centerTitle: true,
        title: Text(
          'My School Documents',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16,
            color: Colors.black, // Optional
          ),
        ),
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
          ), // Optional color
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            IntrinsicWidth(
              stepWidth: 400,
              stepHeight: 30,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: AppColors.primary, width: .5),
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.file_upload_outlined,
                      color: AppColors.background,
                      size: 25,
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Upload Documents",
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColors.background,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.delete_outline_outlined,
                  color: AppColors.lightred,
                  size: 25,
                ),
                SizedBox(width: 6),
                Text(
                  "Delete",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.lightred,
                  ),
                ),
                SizedBox(width: 20),
                Icon(
                  Icons.local_print_shop_outlined,
                  color: AppColors.primary,
                  size: 25,
                ),
                SizedBox(width: 6),
                Text(
                  "Print",
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(width: 20),
                Icon(
                  Icons.local_print_shop_outlined,
                  color: AppColors.primary,
                  size: 25,
                ),
                SizedBox(width: 6),
                Text(
                  "Print In Kiosk ",
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
