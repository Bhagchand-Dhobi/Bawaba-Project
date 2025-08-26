import 'package:get/get.dart';

class MyAddressesController extends GetxController {
  var selectedAddressIndex = 0.obs;

  void selectAddress(int index) {
    selectedAddressIndex.value = index;
  }


}
