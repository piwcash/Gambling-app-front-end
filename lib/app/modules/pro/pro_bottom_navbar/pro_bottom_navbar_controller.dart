import 'package:capturepro/app/modules/pro/pro_chat/pro_recent_chat_view.dart';
import 'package:capturepro/app/modules/pro/pro_home/pro_home_view.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../pro_setting/pro_setting_view.dart';

class ProBottomNavbarController extends GetxController {
  final selectedIndex = 0.obs;

  void changeIndex(int index) async {
    if (index == 1) {
      await Get.toNamed(Routes.PRO_BIDS);
      selectedIndex.value = 0;
      return;
    } else if (index == 3) {
      await Get.toNamed(Routes.PRO_AGREEMENT);
      selectedIndex.value = 0;
      return;
    }
    selectedIndex.value = index;
  }

  final pages = [
    ProHomeView(),
    SizedBox(),
    ProRecentChatView(),
    Text("Home"),
    ProSettingView(),
  ];
}
