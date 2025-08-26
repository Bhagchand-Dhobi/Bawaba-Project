import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../App_Colors/app_colors.dart';
import '../../Getx_controller/onboarding_controller/onboarding_controller.dart';
import '../welcome/welcome.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();

}

class _OnboardingState extends State<Onboarding> {
  final controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.background,

      body: GestureDetector(
        onTap: (){
          FocusScope.of(context).unfocus();

        },
        child: SafeArea(
          child: Stack(
            children: [
              PageView(
                controller: controller.pageController,
                onPageChanged: controller.updatePage,
                children: [
                  // Page 1
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 5),
                          child: Image.asset("assets/images/onboarding_image_1.png"),
                        ),
                        SizedBox(height: 40),
                        Text(
                          "A Gateway to All Your Needs",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textcolorblack,
                          ),
                        ),
                        SizedBox(height: 5),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 40),
                          child: Text(
                            "Explore government services, shop products, print documents, and access school content—all in one app.",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textcolorblack,
                            ),
                          ),
                        ),
                        SizedBox(height: 50),
                      ],
                    ),
                  ),
                  // Page 2
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 5),
                          child: Image.asset("assets/images/onboarding_image_2.png"),
                        ),
                        SizedBox(height: 40),
                        Text(
                          "Request Government Services Anytime",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textcolorblack,
                          ),
                        ),
                        SizedBox(height: 5),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 40),
                          child: Text(
                            "Submit applications, upload documents, and track statuses with ease—no more long queues.",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textcolorblack,
                            ),
                          ),
                        ),
                        SizedBox(height: 50),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 5),
                          child: Image.asset("assets/images/onboarding_image_3.png"),
                        ),
                        SizedBox(height: 40),
                        Text(
                            "Print Documents Nearby",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textcolorblack,
                          ),
                        ),
                        SizedBox(height: 5),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40),
                          child: Text(
                              "Use your mobile to generate a document ID, then pick it up at any Bawaba kiosk across Kuwait.",
                          ),
                        ),
                        SizedBox(height: 50), // 🔹 This was missing
                      ],
                    ),
                  )
                ],
              ),
          
              // Positioned Bottom Section
              Positioned(
                left: 20,
                right: 20,
                bottom: 60,
                child: Obx(() {
                  return Column(
                    children: [
                      // Smooth Page Indicator
                      SmoothPageIndicator(
                        controller: controller.pageController,
                        count: 3,
                        effect: ScrollingDotsEffect(
                          spacing: 8.0,
                          radius: 4.0,
                          dotWidth: 4.0,
                          dotHeight: 4.0,
                          paintStyle: PaintingStyle.fill,
                          dotColor: Colors.grey,
                          activeDotColor: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 50),
                      controller.currentPage.value == 2
                          ? SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            Get.offAll(Welcome());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "Get Started",
                              style: GoogleFonts.inter(
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                color: AppColors.background,
                              ),
                            ),
                          ),
                        ),
                      )
                          : Column(
                        children: [
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: () {
                                controller.nextPage();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Next",
                                      style: GoogleFonts.inter(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.background,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                }),
              ),
            ],
          ),
        ),
      )
      );
  }
}
