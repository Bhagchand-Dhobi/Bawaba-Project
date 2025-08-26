import 'package:get/get.dart';

class DashboardController extends GetxController {
  // var selectedIndex = 0.obs;
  //
  // void changeTab(int index) {
  //   selectedIndex.value = index;
  // }

  RxInt currentIndex = 0.obs;
  onTap(int index){
    currentIndex.value = index;
  }
}
