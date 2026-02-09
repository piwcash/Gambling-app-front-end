import 'package:get/get.dart';

import 'customer_active_job_controller.dart';

class CustomerActiveJobBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomerActiveJobController>(() => CustomerActiveJobController());
  }
}