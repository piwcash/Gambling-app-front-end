import 'package:get/get.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class SelectInterfaceController extends GetxController {
  final selectedInterface = 'User'.obs;

  void selectInterface(String interface) {
    selectedInterface.value = interface;
  }

  void onContinue() {
    Get.toNamed(Routes.AGENT_ADDRESS);
  }
}
