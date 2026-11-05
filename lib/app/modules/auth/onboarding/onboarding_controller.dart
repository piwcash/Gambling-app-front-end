import 'dart:async';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/storage/storage.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class OnboardingController extends GetxController {
  static const Duration _navigationDelay = Duration(seconds: 3);

  Timer? _navigationTimer;

  @override
  void onReady() {
    super.onReady();
    startAutoNavigation();
  }

  void startAutoNavigation() {
    _navigationTimer?.cancel();
    _navigationTimer = Timer(_navigationDelay, navigateToNextScreen);
  }

  void navigateToNextScreen() {
    Get.offAllNamed(Routes.SELECT_INTERFACE);
  }

  @override
  void onClose() {
    _navigationTimer?.cancel();
    super.onClose();
  }
}
