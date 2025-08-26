import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  var selectedIndex = 0.obs;
  var currentPage = 0.obs;

  PageController pageController = PageController();

  void selectStudent(int index) {
    selectedIndex.value = index;
  }

  void updatePage(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < 2) {
      pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }
}
