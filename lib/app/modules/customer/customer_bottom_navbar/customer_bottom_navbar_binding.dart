import 'package:get/get.dart';
import '../../pro/pro_chat/pro_chat_controller.dart';
import 'customer_bottom_navbar_controller.dart';

class CustomerBottomNavbarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomerBottomNavbarController>(
      () => CustomerBottomNavbarController(),
    );
    if (!Get.isRegistered<ProChatController>()) {
      Get.lazyPut<ProChatController>(() => ProChatController());
    }
    // jdskfjsdf
  }
}
