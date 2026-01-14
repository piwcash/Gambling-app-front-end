import 'package:get/get.dart';

class CustomerBottomNavbarController extends GetxController {
  var currentIndex = 0.obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }

  void onAddTap() {
    // Navigate to create / add flow
    // Get.toNamed(Routes.CREATE_JOB);
  }
}
