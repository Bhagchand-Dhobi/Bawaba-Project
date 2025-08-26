import 'package:bawaba_project/Screen/Student_Services/payment_method.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../App_Colors/app_colors.dart';
import 'maths.dart';
import 'my_school_documents.dart';

class Algebra101 extends StatefulWidget {
  const Algebra101({super.key});

  @override
  State<Algebra101> createState() => _Algebra101State();
}

class _Algebra101State extends State<Algebra101> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        centerTitle: true,
        title: Text(
          'Algebra101',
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              ListView.builder(
                shrinkWrap: true,
                itemCount: 6,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  bool selected = index == 0;
                  return Padding(
                    padding: EdgeInsets.only(bottom: 10),
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: AppColors.background,
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                "assets/images/Algebra_101.png",
                                width: 101,
                                height: 93,
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Title of the content',
                                          style: GoogleFonts.openSans(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.textcolorblack,
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: selected
                                                ? AppColors.primary
                                                      .withOpacity(.2)
                                                : AppColors.lightred
                                                      .withOpacity(.1),
                                            border: Border.all(
                                              color: selected
                                                  ? Colors.green.withOpacity(
                                                      .3,
                                                    )
                                                  : AppColors.lightred
                                                        .withOpacity(.3),
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Container(
                                                width: 10,
                                                height: 10,
                                                decoration: BoxDecoration(
                                                  color: selected
                                                      ? AppColors.green
                                                      : AppColors.lightred,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                              SizedBox(width: 6),
                                              Text(
                                                selected ? "Free" : 'Paid',
                                                style: TextStyle(
                                                  color: selected
                                                      ? Colors.green
                                                      : AppColors.lightred,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    IntrinsicWidth(
                                      stepWidth: 350,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          if (index == 0) {
                                            Get.to(MySchoolDocuments());
                                          } else {
                                            Get.to(PaymentMethod());
                                          }
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColors.primary,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(30),
                                          ),
                                        ),
                                        child: Center(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                "Buy Now 80 Credits",
                                                style: GoogleFonts.inter(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.background,
                                                ),
                                              ),
                                              SizedBox(width: 5),
                                              Image.asset(
                                                'assets/images/credit_image.png',
                                                width: 20,
                                                height: 20,
                                                color: AppColors.background,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: 10),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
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
    );
  }
}
