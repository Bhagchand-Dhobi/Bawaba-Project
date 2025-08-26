import 'package:bawaba_project/App_Colors/app_colors.dart';
import 'package:bawaba_project/Screen/Student_Services/preparatory.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Common_App_Bar/common_app_bar.dart';

class StudentServices extends StatefulWidget {
  const StudentServices({super.key});

  @override
  State<StudentServices> createState() => _StudentServicesState();
}

class _StudentServicesState extends State<StudentServices> {
  final List<Map<String, String>> itemList = [
    {"name": "Primary", "image": "assets/images/primary_student.png"},
    {"name": "Preparatory", "image": "assets/images/priparatory_student.png"},
    {"name": "Secondary", "image": "assets/images/Secondary_student.png"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(title: "Student Services"),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: AppColors.primary.withOpacity(.2),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/student_service_cart.png',
                        width: 61,
                        height: 61,
                      ),
                      SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Go To My School Documents",
                            style: GoogleFonts.openSans(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textcolorblack,
                            ),
                          ),
                          Text(
                            "Access all your academic files in one place",
                            style: GoogleFonts.openSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColors.lightgrey1,
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Icon(Icons.arrow_forward_ios, color: AppColors.primary),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                 Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: (){
                          Get.to(Preparatory());
                        },
                        child: GridView.builder(
                          itemCount: 3,
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 12,
                                crossAxisSpacing: 12,
                                mainAxisExtent: 200,
                              ),
                          itemBuilder: (context, index) {
                            final item = itemList[index];

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 163,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    color: AppColors.primary.withOpacity(.2),
                                  ),
                                  child: Center(
                                    child: Image.asset(
                                      item["image"]!,
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  item["name"] ?? "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.openSans(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                SizedBox(height: 20,),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 20,vertical: 30),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: AppColors.lightgrey1.withOpacity(.1),
                  ),
                  child: Center(
                    child: Text(
                      'ADs banner',
                      style: GoogleFonts.openSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textcolorblack,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
