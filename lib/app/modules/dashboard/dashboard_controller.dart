import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/favourites/favourites_controller.dart';
import 'package:sportbetting/app/modules/favourites/favourites_view.dart';
import 'package:sportbetting/app/modules/home/home_controller.dart';
import 'package:sportbetting/app/modules/home/home_view.dart';
import 'package:sportbetting/app/modules/more/screen/more_controller.dart';
import 'package:sportbetting/app/modules/more/screen/more_view.dart';
import 'package:sportbetting/app/modules/search/search_controller.dart';
import 'package:sportbetting/app/modules/search/search_view.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class DashboardController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  final List<Widget> screens = const [
    HomeView(),
    SearchView(),
    FavouritesView(),
    MoreView(),
  ];

  final List<DashboardNavItemModel> navItems = const [
    DashboardNavItemModel(
      label: AppStrings.home,
      selectedIcon: AppAssets.iconsHouse,
      unselectedIcon: AppAssets.iconsUnselectHome,
    ),
    DashboardNavItemModel(
      label: AppStrings.search,
      selectedIcon: AppAssets.iconsSearch,
    ),
    DashboardNavItemModel(
      label: AppStrings.favourite,
      selectedIcon: AppAssets.iconsFullFavourites,
      unselectedIcon: AppAssets.iconsFavourites,
    ),
    DashboardNavItemModel(
      label: AppStrings.more,
      selectedIcon: AppAssets.iconsMore,
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    _registerControllers();
    Get.find<MoreController>().fetchProfile();
  }

  void _registerControllers() {
    _putIfNeeded<HomeController>(HomeController());
    _putIfNeeded<SearchNavController>(SearchNavController());
    _putIfNeeded<FavouritesController>(FavouritesController());
    _putIfNeeded<MoreController>(MoreController());
  }

  void _putIfNeeded<T extends Object>(T controller) {
    if (!Get.isRegistered<T>()) {
      Get.put<T>(controller);
    }
  }

  Future<void> onTabSelected(int index) async {
    if (index < 0 || index >= screens.length) return;
    if (index == 1) {
      selectedIndex.value = 0;
      await Get.toNamed(Routes.SEARCH);
      selectedIndex.value = 0;
      return;
    }

    if (selectedIndex.value == index) return;
    selectedIndex.value = index;

    if (index == 3 && Get.isRegistered<MoreController>()) {
      Get.find<MoreController>().onMoreViewOpened();
    }
  }

  bool isSelected(int index) => selectedIndex.value == index;
}

class DashboardNavItemModel {
  final String label;
  final String selectedIcon;
  final String? unselectedIcon;

  const DashboardNavItemModel({
    required this.label,
    required this.selectedIcon,
    this.unselectedIcon,
  });
}
