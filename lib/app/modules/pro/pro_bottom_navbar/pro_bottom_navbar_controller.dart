import 'package:capturepro/app/modules/pro/pro_chat/pro_recent_chat_view.dart';
import 'package:capturepro/app/modules/pro/pro_home/pro_home_view.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:capturepro/socket/socket_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../pro_bids/pro_bid_screen/pro_accept_bid_list_view.dart';
import '../pro_setting/pro_setting_view.dart';

class ProBottomNavbarController extends GetxController {
  final selectedIndex = 0.obs;

  @override
  void onInit() {
    SocketHelper().initSocket();
    super.onInit();
  }

  void changeIndex(int index) async {
    if (index == 3) {
      await Get.toNamed(Routes.PRO_AGREEMENT);
      selectedIndex.value = 0;
      return;
    }
    selectedIndex.value = index;
  }

  final pages = [
    ProHomeView(),
    ProAcceptBidListView(),
    ProRecentChatView(),
    Text("Home"),
    ProSettingView(),
  ];
}
