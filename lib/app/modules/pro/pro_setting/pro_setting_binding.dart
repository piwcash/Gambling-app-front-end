import 'package:get/get.dart';
import 'pro_setting_controller.dart';

class ProSettingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProSettingController>(() => ProSettingController());
  }
}
