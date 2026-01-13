import 'package:get/get.dart';
import 'pro_license_and_insurance_controller.dart';

class ProLicenseAndInsuranceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProLicenseAndInsuranceController>(() => ProLicenseAndInsuranceController());
  }
}
