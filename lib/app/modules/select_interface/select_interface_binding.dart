import 'package:get/get.dart';
import 'select_interface_controller.dart';

class SelectInterfaceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SelectInterfaceController>(() => SelectInterfaceController());
  }
}
