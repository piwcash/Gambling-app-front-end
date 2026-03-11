import 'package:get/get.dart';
import 'customer_agreement_controller.dart';

class CustomerAgreementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomerAgreementController>(
          () => CustomerAgreementController(),
      fenix: true,
    );
  }
}