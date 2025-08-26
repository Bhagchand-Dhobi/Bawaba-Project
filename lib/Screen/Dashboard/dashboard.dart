// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../App_Colors/app_colors.dart';
// import '../../Getx_controller/Dashboard_controller/dashboard_controller.dart';
// import '../Home/home.dart';
// import '../Kiosk/kiosk.dart';
// import '../My_Documents/my_documents.dart';
// import '../Profile/profile.dart';
// import '../Student_Services/student_services.dart';
//
// class Dashboard extends StatefulWidget {
//   const Dashboard({super.key});
//
//   @override
//   State<Dashboard> createState() => _DashboardState();
// }
//
// class _DashboardState extends State<Dashboard> {
//   final DashboardController controller1 = Get.put(DashboardController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       bottomNavigationBar: Obx(
//         () => BottomNavigationBar(
//           currentIndex: controller1.selectedIndex.value,
//           selectedItemColor: AppColors.primary,
//           unselectedItemColor: AppColors.textcolorblack,
//           backgroundColor: AppColors.background,
//           onTap: (value) {
//             controller1.changeTab(value);
//           },
//           type: BottomNavigationBarType.fixed,
//           items: [
//             BottomNavigationBarItem(
//               icon: Image.asset(
//                 "assets/images/home.png",
//                 width: 24,
//                 height: 24,
//               ),
//               label: "Home",
//             ),
//             BottomNavigationBarItem(
//               icon: Image.asset(
//                 "assets/images/student.png",
//                 width: 24,
//                 height: 24,
//               ),
//               label: "Student Service",
//             ),
//
//             BottomNavigationBarItem(
//               icon: Image.asset(
//                 "assets/images/mydocuments.png",
//                 width: 24,
//                 height: 24,
//               ),
//               label: "My Documents",
//             ),
//             BottomNavigationBarItem(
//               icon: Image.asset(
//                 "assets/images/kiosk.png",
//                 width: 24,
//                 height: 24,
//               ),
//               label: "Kisko",
//             ),
//             BottomNavigationBarItem(
//               icon: Image.asset(
//                 "assets/images/profile.png",
//                 width: 24,
//                 height: 24,
//               ),
//               label: "Profile",
//             ),
//           ],
//         ),
//       ),
//       body: Obx(
//         () => switch (controller1.selectedIndex.value) {
//           0 => Home(),
//           1 => StudentServices(),
//           2 => MyDocuments(),
//           3 => Kiosk(),
//           4 => Profile(),
//
//           int() => throw UnimplementedError(),
//         },
//       ),
//     );
//   }
// }
import 'package:bawaba_project/Getx_controller/Dashboard_controller/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../App_Colors/app_colors.dart';
import '../Home/home.dart';
import '../Kiosk/kiosk.dart';
import '../My_Documents/my_documents.dart';
import '../Profile/profile.dart';
import '../Student_Services/student_services.dart';

class DashBoardScreen extends StatefulWidget {
  @override
  _DashBoardScreenState createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  final DashboardController controller = Get.put(DashboardController());

  Widget _buildNavItem({
    required String image,
    required String text,
    required int index,
  }) {
    return GestureDetector(
      onTap: () => controller.onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Obx(() {
        bool isSelected = controller.currentIndex.value == index;
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: isSelected ? 15 : 0,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : AppColors.background,
            borderRadius: BorderRadius.circular(60),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                image,
                width: 24,
                height: 24,
                fit: BoxFit.fill,
                color: isSelected ? Colors.white : AppColors.lightgrey1,
              ),
              SizedBox(width: 5),
              Text(
                isSelected ? text :"",
                style: GoogleFonts.montserrat(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? Colors.white : AppColors.lightgrey1,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        switch (controller.currentIndex.value) {
          case 0:
            return Home();
          case 1:
            return StudentServices();
          case 2:
            return MyDocuments();
          case 3:
            return Kiosk();
          case 4:
            return Profile();
          default:
            return Home(); // Fallback
        }
      }),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: EdgeInsets.only( top: 20, bottom: 27),
          decoration: BoxDecoration(
            color: AppColors.background,
            border: Border.all(
              color: AppColors.lightgrey,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                image: "assets/images/home.png",
                index: 0,
                text: "Home",
              ),
              _buildNavItem(
                image: "assets/images/student.png",
                index: 1,
                text: "Services",
              ),
              _buildNavItem(
                image: "assets/images/mydocuments.png",
                index: 2,
                text: "Documents",
              ),
              _buildNavItem(
                image: "assets/images/kiosk.png",
                index: 3,
                text: "Kiosk",
              ),
              _buildNavItem(
                image: "assets/images/profile.png",
                index: 4,
                text: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
