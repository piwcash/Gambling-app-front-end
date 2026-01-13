import 'package:get/get.dart';
import 'pro_create_business_details_controller.dart';

class ProCreateBusinessDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProCreateBusinessDetailsController>(() => ProCreateBusinessDetailsController());
  }
}
