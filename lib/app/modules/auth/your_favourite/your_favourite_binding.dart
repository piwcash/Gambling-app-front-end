import 'package:get/get.dart';
import 'your_favourite_controller.dart';

class YourFavouriteBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<YourFavouriteController>(() => YourFavouriteController());
  }
}
