import 'package:get/get.dart';
import 'pro_bids_controller.dart';

class ProBidsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProBidsController>(() => ProBidsController());
  }
}
