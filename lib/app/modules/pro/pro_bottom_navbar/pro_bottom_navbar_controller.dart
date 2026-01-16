import 'package:capturepro/app/modules/pro/pro_home/pro_home_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProBottomNavbarController extends GetxController {
  final selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  final pages = [
    ProHomeView(),
    Text("Home"),
    Text("Home"),
    Text("Home"),
    Text("Home"),
  ];
}
