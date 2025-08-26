import 'package:bawaba_project/App_Colors/app_colors.dart';
import 'package:bawaba_project/Screen/Common_App_Bar/common_app_bar.dart';
import 'package:bawaba_project/Screen/Home/best_deal.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'home_search.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<Map<String, String>> items = [
    {'image': 'assets/images/shop_product.png', 'label': 'Shop Products'},
    {'image': 'assets/images/student_service.png', 'label': 'Student Service'},
    {'image': 'assets/images/request_service.png', 'label': 'Request Service'},
  ];

  int selectIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(title: ""),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: SafeArea(
            bottom: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CarouselSlider(
                  options: CarouselOptions(
                    onPageChanged: (index, reason) {
                      setState(() {
                        selectIndex = index;
                      });
                    },
                    autoPlay: true,
                    enlargeCenterPage: true,
                    viewportFraction: 1.08,
                    height: 200.0,
                  ),
                  items: [1, 2, 3].map((i) {
                    return Builder(
                      builder: (BuildContext context) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            height: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppColors.primary.withOpacity(.2),
                            ),
                            child: Image.asset('assets/images/banner.png'),
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
                SizedBox(height: 15),
                Center(
                  child: AnimatedSmoothIndicator(
                    activeIndex: selectIndex,
                    count: 3,
                    effect: ScrollingDotsEffect(
                      spacing: 8.0,
                      radius: 12.0,
                      dotWidth: 10.0,
                      dotHeight: 10.0,
                      paintStyle: PaintingStyle.fill,
                      dotColor: Colors.grey,
                      activeDotColor: AppColors.primary,
                    ),
                  ),
                ),
                SizedBox(height: 30),
                TextFormField(
                  onTap: (){
                    Get.to(HomeSearch());
                  },
                  decoration: InputDecoration(
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Image.asset(
                        'assets/images/Search_icon.png',
                        height: 16,
                        width: 16,
                      ),
                    ),
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Image.asset(
                        'assets/images/filter_icon.png',
                        height: 16,
                        width: 16,
                      ),
                    ),
                    hintText: 'Search for product or service',
                    hintStyle: GoogleFonts.openSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.darkGrey.withOpacity(.6),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: AppColors.primary,
                        width: 1,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: AppColors.primary,
                        width: 1,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                ),
                SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(3, (i) {
                    return Column(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: AppColors.primary.withOpacity(.2),
                          ),
                          child: Center(
                            child: Image.asset(
                              items[i]['image']!,
                              width: 18,
                              height: 19,
                            ),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          items[i]['label']!,
                          style: GoogleFonts.openSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textcolorblack,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    );
                  }),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'My School Documents',
                      style: GoogleFonts.openSans(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textcolorblack,
                      ),
                    ),
                    Text(
                      'View All',
                      style: GoogleFonts.openSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 180,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 6,
                    padding: const EdgeInsets.only(top: 10),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Column(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Colors.grey.shade200,
                              ),
                              child: Image.asset("assets/images/banner.png"),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Title",
                              style: GoogleFonts.openSans(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                shape: const StadiumBorder(),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 0,
                                ),
                              ),
                              child: index == 1
                                  ? Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          "Buy 80 Credits",
                                          style: GoogleFonts.openSans(
                                            fontSize: 12,
                                            color: AppColors.background,
                                          ),
                                        ),
                                        SizedBox(width: 6),
                                        Image.asset(
                                          'assets/images/credit_image.png',
                                          height: 9,
                                          width: 8,
                                          color: AppColors.background,
                                        ),
                                      ],
                                    )
                                  : Text(
                                      "View",
                                      style: GoogleFonts.openSans(
                                        fontSize: 12,
                                        color: AppColors.background,
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Best Deals',
                      style: GoogleFonts.openSans(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textcolorblack,
                      ),
                    ),
                    InkWell(
                      onTap: (){
                        Get.to(BestDeal());
                      },
                      child: Text(
                        'View All',
                        style: GoogleFonts.openSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                SizedBox(
                  height: 240,
                  child: GridView.builder(
                    itemCount: 2,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: .75,
                    ),
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            height: 163,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: Colors.grey.shade200,
                            ),
                            child: Image.asset("assets/images/banner.png"),
                          ),
                          SizedBox(height: 8),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.star_border,
                                color: AppColors.ambarcolor,
                                size: 18,
                              ),
                              SizedBox(width: 2),
                              Text(
                                "5.0",
                                style: GoogleFonts.openSans(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.ambarcolor,
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                "80 Reviews",
                                style: GoogleFonts.openSans(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.lightgrey1,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8,),
                          Text(
                            "Printer HP",
                            style: GoogleFonts.openSans(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "400 KD",
                                style: GoogleFonts.openSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                "600 KD",
                                style: GoogleFonts.openSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.lineThrough,
                                  color: AppColors.darkGrey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Sponsored By",
                  style: GoogleFonts.openSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textcolorblack,
                  ),
                ),
                Row(
                  children: [
                    Image.asset(
                      'assets/images/sponser_image1.png',
                      height: 70,
                      width: 56,
                    ),
                    SizedBox(width: 10),
                    Image.asset(
                      'assets/images/sponser_image2.png',
                      height: 70,
                      width: 56,
                    ),
                    SizedBox(width: 10),
                    Image.asset(
                      'assets/images/sponser_image3.png',
                      height: 70,
                      width: 56,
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
