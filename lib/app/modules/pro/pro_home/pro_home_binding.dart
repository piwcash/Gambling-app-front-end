import 'package:capturepro/app/modules/pro/pro_home/pro_home_controller.dart';
import 'package:get/get.dart';

class ProHomeBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ProHomeController>()) {
      Get.lazyPut<ProHomeController>(() => ProHomeController());
    }
  }
}
