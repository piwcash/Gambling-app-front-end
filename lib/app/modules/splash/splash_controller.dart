import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/storage/storage.dart';
import 'package:capturepro/app/common/util/enums.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();

    Future.delayed(const Duration(seconds: 3), () {
      checkLoginAndNavigate();
    });
  }

  void checkLoginAndNavigate() {
    final token = Storage.getValue(Constants.token);
    final role = Storage.getValue(Constants.role);

    if (token == null || token.isEmpty) {
      Get.offNamed(Routes.ONBOARDING);
      return;
    }
    if (role == Roles.customer.name) {
      Get.offNamed(Routes.CUSTOMER_BOTTOM_NAVBAR);
    } else if (role == Roles.pro.name) {
      Get.offNamed(Routes.PRO_BOTTOM_NAVBAR);
    } else {
      Get.offNamed(Routes.ONBOARDING);
    }
  }
}
