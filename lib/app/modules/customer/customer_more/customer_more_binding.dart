import 'package:get/get.dart';
import 'customer_more_controller.dart';

class CustomerMoreBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomerMoreController>(() => CustomerMoreController(),

      );
  }
}
