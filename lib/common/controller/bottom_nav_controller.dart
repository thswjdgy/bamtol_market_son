// lib/common/controller/bottom_nav_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavController extends GetxController
    with GetTickerProviderStateMixin {
  late TabController tabController;       // ----- 2
  RxInt menuIndex = 0.obs;                // ----- 1

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 5, vsync: this); // ----- 3
  }

  void changeBottomNav(int index) {
    menuIndex(index);
    tabController.animateTo(index);
  }
}
