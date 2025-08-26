import 'package:get/get.dart';

class FilterController extends GetxController {
  var selectedIndex = (-1).obs;

  void selectMinistry(int index) {
    selectedIndex.value = index;
  }

  void resetFilter() {
    selectedIndex.value = -1;
  }

  void applyFilter(List<String> ministries) {
    if (selectedIndex.value != -1 && selectedIndex.value < ministries.length) {
      print("Applied Filter: ${ministries[selectedIndex.value]}");
    } else {
      print("No ministry selected");
    }
  }
}