import 'package:capturepro/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../common_notification/pro_notification_controller.dart';

class CustomerBottomNavbarController extends GetxController {
  var currentIndex = 0.obs;

  @override
  void onInit() {
    Get.put(ProNotificationController()).getNotificationList();
    super.onInit();
  }

  void changeTab(int index) async {
    if (index == 2) {
      await Get.toNamed(Routes.CUSTOMER_NEW_JOB_COMBINED_VIEW);
      currentIndex.value = 0;
      return;
    }
    currentIndex.value = index;
  }

  void onAddTap() {
    // Navigate to create / add flow
    // Get.toNamed(Routes.CREATE_JOB);
  }
}
