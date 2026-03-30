import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_community/pro_community_controller.dart';
import 'package:get/get.dart';

class ProCommunityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProCommunityController>(() => ProCommunityController());
  }
}
