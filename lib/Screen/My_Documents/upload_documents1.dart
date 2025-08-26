import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../App_Colors/app_colors.dart';

class UploadDocuments1 extends StatefulWidget {
  const UploadDocuments1({super.key});

  @override
  State<UploadDocuments1> createState() => _UploadDocuments1State();
}

class _UploadDocuments1State extends State<UploadDocuments1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Upload Documents"),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon:  Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textcolorblack),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 20,vertical: 16),
        child: SafeArea(
          bottom: true,
          child: Column(
            children: [
              ListView.builder(
                shrinkWrap: true,
                itemCount: 6,
                padding: EdgeInsets.zero,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey.shade200),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Document Name",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.image, color: Colors.blue),
                            SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text("file.jpg"),
                                Text(
                                  "12/05/2025  •  2.4 KB",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Icon(Icons.delete_outline_outlined, color: AppColors.lightred, size: 20),
                            const SizedBox(width: 10),
                            Icon(
                              Icons.remove_red_eye,
                              color: Colors.black,
                              size: 20,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
              Spacer(),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(30),
                ),
                alignment: Alignment.center,
                child:  Text(
                  "Continue",
                  style: GoogleFonts.openSans(fontSize: 16,fontWeight: FontWeight.w400,color: AppColors.background),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
