import 'package:get/get.dart';
import 'pro_create_payment_controller.dart';

class ProCreatePaymentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProCreatePaymentController>(() => ProCreatePaymentController());
  }
}
