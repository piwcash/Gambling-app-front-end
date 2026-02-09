import 'package:get/get.dart';
import 'customer_badge_controller.dart';

class CustomerBadgeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomerBadgeController>(() => CustomerBadgeController());
  }
}
