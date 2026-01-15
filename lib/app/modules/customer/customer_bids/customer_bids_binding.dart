import 'package:get/get.dart';
import 'customer_bids_controller.dart';

class CustomerBidsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomerBidsController>(() => CustomerBidsController());
  }
}
