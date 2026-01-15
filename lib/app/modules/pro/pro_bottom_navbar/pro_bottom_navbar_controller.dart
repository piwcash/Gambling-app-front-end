import 'package:capturepro/app/modules/home/views/home_view.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ProBottomNavbarController extends GetxController {
  final selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  final pages = const [
    HomeView(),
    HomeView(),
    HomeView(),
    HomeView(),
    HomeView(),

    // BidsView(),
    // MessagesView(),
    // AgreementsView(),
    // MoreView(),
  ];
}
