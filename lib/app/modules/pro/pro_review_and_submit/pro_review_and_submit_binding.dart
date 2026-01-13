import 'package:get/get.dart';
import 'pro_review_and_submit_controller.dart';

class ProReviewAndSubmitBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProReviewAndSubmitController>(() => ProReviewAndSubmitController());
  }
}
