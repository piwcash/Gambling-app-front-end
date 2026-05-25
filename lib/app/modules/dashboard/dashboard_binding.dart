import 'package:get/get.dart';
import 'package:sportbetting/app/modules/favourites/favourites_controller.dart';
import 'package:sportbetting/app/modules/home/home_controller.dart';
import 'package:sportbetting/app/modules/more/screen/more_controller.dart';
import 'package:sportbetting/app/modules/search/search_controller.dart';
import 'dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController(), fenix: true);
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<SearchNavController>(() => SearchNavController(), fenix: true);
    Get.lazyPut<FavouritesController>(
      () => FavouritesController(),
      fenix: true,
    );
    Get.lazyPut<MoreController>(() => MoreController(), fenix: true);
  }
}
