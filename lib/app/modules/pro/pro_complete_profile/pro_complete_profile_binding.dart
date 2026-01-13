import 'package:get/get.dart';
import 'pro_complete_profile_controller.dart';

class ProCompleteProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProCompleteProfileController>(() => ProCompleteProfileController());
  }
}
