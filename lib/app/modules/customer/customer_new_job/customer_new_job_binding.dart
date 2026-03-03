import 'package:get/get.dart';
import 'customer_new_job_controller.dart';

class CustomerNewJobBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomerNewJobController>(
          () => CustomerNewJobController(),
      fenix: true,
    );
  }
}
