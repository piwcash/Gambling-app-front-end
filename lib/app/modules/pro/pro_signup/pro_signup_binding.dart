import 'package:get/get.dart';
import 'pro_signup_controller.dart';

class ProSignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProSignupController>(() => ProSignupController());
  }
}
