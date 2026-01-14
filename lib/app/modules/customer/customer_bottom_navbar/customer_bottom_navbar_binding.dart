import 'package:get/get.dart';
import 'customer_bottom_navbar_controller.dart';

class CustomerBottomNavbarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomerBottomNavbarController>(() => CustomerBottomNavbarController());
  }
}
