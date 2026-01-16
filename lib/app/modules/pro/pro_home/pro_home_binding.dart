import 'package:capturepro/app/modules/pro/pro_home/pro_home_controller.dart';
import 'package:get/get.dart';

class ProHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProHomeController>(() => ProHomeController());
  }
}
