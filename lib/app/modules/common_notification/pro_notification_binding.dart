import 'package:get/get.dart';
import 'pro_notification_controller.dart';

class ProNotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProNotificationController>(() => ProNotificationController());
  }
}
