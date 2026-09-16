import 'package:get/get.dart';
import 'jackpot_listing_controller.dart';

class JackpotListingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JackpotListingController>(() => JackpotListingController());
  }
}
