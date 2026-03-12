import 'package:get/get.dart';
import 'pro_chat_controller.dart';

class ProChatBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ProChatController>()) {
      Get.lazyPut<ProChatController>(() => ProChatController());
    }
  }
}
