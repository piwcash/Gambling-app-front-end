import 'package:get/get.dart';
import 'pro_agreement_controller.dart';

class ProAgreementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProAgreementController>(() => ProAgreementController());
  }
}
