import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../App_Colors/app_colors.dart';
import '../../Getx_controller/Filter_Controller/filtercontroller.dart';
import '../../Getx_controller/My_document_list_controller/documents_list_controller.dart';
import '../Common_App_Bar/common_app_bar.dart';
import 'deparetment_name.dart';

class MyDocuments extends StatefulWidget {
  const MyDocuments({super.key});

  @override
  State<MyDocuments> createState() => _MyDocumentsState();
}

class _MyDocumentsState extends State<MyDocuments> {

  final filterController = Get.put(FilterController());
  final documentsController = Get.put(DocumentsListController());

  final List<String> ministries = [
    "Interior", "Foreign Affairs", "Education", "Health", "Justice"
  ];
  final List<Map<String, String>> items = [
    {'label': 'Available Services'},
    {'label': 'My Services Requests'},
    {'label': 'My Inbox'},
  ];
  final List<Map<String, String>> item = [
    {
      'image': 'assets/images/Ministry_of_forgien.png',
      'label': 'Ministry of Foreign Affairs',
    },
    {
      'image': 'assets/images/Ministry_of_education.png',
      'label': 'Ministry of Education',
    },
    {
      'image': 'assets/images/Ministry_of_health.png',
      'label': 'Ministry of Health',
    },
    {
      'image': 'assets/images/Ministry_of_justice.png',
      'label': 'Ministry of Justice',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(title: "My Documents"),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SafeArea(
          child: Obx(
            () => SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tab Buttons Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(items.length, (i) {
                      bool isSelected = documentsController.selectIndex.value == i;

                      return GestureDetector(
                        onTap: () => documentsController.changeIndex(i),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.background,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: AppColors.primary.withOpacity(0.2),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            items[i]['label']!,
                            style: GoogleFonts.openSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.textcolorblack,
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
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
                        child: InkWell(
                          onTap:  () {
                      showModalBottomSheet(
                      useSafeArea: true,
                      backgroundColor: Colors.white,
                      context: context,
                      builder: (context) {
                      return Padding(
                      padding: const EdgeInsets.only(right: 20,left: 20,top: 10,bottom: 80) ,// Top/Left/Right/Bottom
                      child: Column(

                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text(
                                "Filter",
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                              ),
                              Icon(Icons.close),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // 🔹 Section Title
                          const Text(
                            "Ministry",
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(height: 16),

                          Obx(() => Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: List.generate(ministries.length, (index) {
                              bool isSelected = filterController.selectedIndex.value == index;
                              return GestureDetector(
                                onTap: () => filterController.selectMinistry(index),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: isSelected ? AppColors.primary : AppColors.background,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: AppColors.primary.withOpacity(.2)),
                                  ),
                                  child: Text(
                                    ministries[index],
                                    style: TextStyle(
                                      color: isSelected ? AppColors.background : AppColors.textcolorblack,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          )),
                          const SizedBox(height: 30),
                          Obx(() {
                            bool isSelected = filterController.selectedIndex.value != -1;

                            return Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {
                                      filterController.resetFilter();
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: isSelected ? AppColors.primary : AppColors.background,
                                      padding: const EdgeInsets.symmetric(vertical: 14),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      side: const BorderSide(color: Colors.teal),
                                    ),
                                    child: Text(
                                      "Reset",
                                      style: TextStyle(
                                        color: isSelected ? AppColors.background : AppColors.textcolorblack,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {
                                      filterController.applyFilter(ministries); //
                                      Navigator.pop(context);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: isSelected ? AppColors.primary : AppColors.background,
                                      padding: const EdgeInsets.symmetric(vertical: 14),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                    ),
                                    child: Text(
                                      "Filter",
                                      style: TextStyle(
                                        color: isSelected ? AppColors.primary : AppColors.textcolorblack,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }),
                        ],
                      ),
                      );

                      },
                      );
                      },
                          child: Image.asset(
                            'assets/images/filter_icon.png',
                            height: 16,
                            width: 16,
                          ),
                        ),
                      ),
                      hintText: 'Search',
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
                  Padding(
                    padding: const EdgeInsets.all(16), // outer margin
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  'assets/images/document_ministry.png',
                                  height: 48,
                                  width: 48,
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  'Ministry of Interior',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const Icon(Icons.keyboard_arrow_up),
                          ],
                        ),
                        const SizedBox(height: 16),
                        GridView.builder(
                          itemCount: 6,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: .9,
                              ),
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                InkWell(
                                  onTap: (){
                                    Get.to(DeparetmentName());
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    height: 98,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade100,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.shade300.withOpacity(
                                            0.3,
                                          ),
                                          spreadRadius: 1,
                                          blurRadius: 4,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  'Department',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: 4,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 25),
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: AppColors.background,
                              ),
                              child: Row(
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(
                                        item[index]['image']!,
                                        width: 48,
                                        height: 48,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        item[index]['label']!,

                                        style: GoogleFonts.openSans(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  const Icon(Icons.keyboard_arrow_down),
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
                  SizedBox(height: 20,),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
