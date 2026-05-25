import 'package:get/get.dart';
import 'auth_signup_controller.dart';

class AuthSignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthSignupController>(() => AuthSignupController());
  }
}
