import 'package:get/get.dart';
import '../pro_chat/pro_chat_controller.dart';
import '../pro_home/pro_home_controller.dart';
import 'pro_bottom_navbar_controller.dart';

class ProBottomNavbarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProBottomNavbarController>(() => ProBottomNavbarController());
    if (!Get.isRegistered<ProHomeController>()) {
      Get.lazyPut<ProHomeController>(() => ProHomeController());
    }
    if (!Get.isRegistered<ProChatController>()) {
      Get.lazyPut<ProChatController>(() => ProChatController());
    }
  }
}
