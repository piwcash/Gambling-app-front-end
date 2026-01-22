import 'package:get/get.dart';
import 'pro_chat_controller.dart';

class ProChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProChatController>(() => ProChatController());
  }
}
