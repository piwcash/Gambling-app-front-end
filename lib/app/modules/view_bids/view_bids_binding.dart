import 'package:get/get.dart';
import 'view_bids_controller.dart';

class ViewBidsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ViewBidsController>(() => ViewBidsController());
  }
}
