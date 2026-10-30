import 'package:get/get.dart';
import 'package:sportbetting/app/common/storage/storage.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class SelectInterfaceController extends GetxController {
  static const selectedInterfaceKey = 'selected_interface';

  final selectedInterface =
      (Storage.getValue<String>(selectedInterfaceKey) ?? 'User').obs;

  Future<void> selectInterface(String interface) async {
    selectedInterface.value = interface;
    await Storage.saveValue(selectedInterfaceKey, interface);
  }

  Future<void> onContinue() async {
    await Storage.saveValue(selectedInterfaceKey, selectedInterface.value);
    Get.toNamed(Routes.AUTH_LOGIN);
  }
}
