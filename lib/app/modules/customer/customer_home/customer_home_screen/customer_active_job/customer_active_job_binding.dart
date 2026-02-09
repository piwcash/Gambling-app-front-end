import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import 'customer_active_job_controller.dart';
import 'customer_active_job_controller.dart';

class CustomerActiveJobBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomerActiveJobController>(() => CustomerActiveJobController());
  }
}