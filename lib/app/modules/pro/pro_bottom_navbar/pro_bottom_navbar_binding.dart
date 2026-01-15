import 'package:get/get.dart';
import 'pro_bottom_navbar_controller.dart';

class ProBottomNavbarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProBottomNavbarController>(() => ProBottomNavbarController());
  }
}
