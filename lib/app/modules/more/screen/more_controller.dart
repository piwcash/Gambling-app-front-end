import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class MoreController extends GetxController {
  final changePasswordFormKey = GlobalKey<FormState>();
  final oldPassword = TextEditingController();
  final newPassword = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final changePhoneNumber = TextEditingController();
  final changeCountry = TextEditingController();
  final changeEmail = TextEditingController();
  final editProfileName = TextEditingController();
  final editProfileCountry = TextEditingController();

  final obscureOldPassword = true.obs;
  final obscureNewPassword = true.obs;
  final obscureConfirmPassword = true.obs;
  final ApiHelper _apiHelper = ApiHelper.to;

  void toggleOldPasswordVisibility() {
    obscureOldPassword.toggle();
  }

  void toggleNewPasswordVisibility() {
    obscureNewPassword.toggle();
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.toggle();
  }

  void onSettingItemTap(MoreSettingItemModel item) {
    switch (item.title) {
      case 'Change Password':
        Get.toNamed(Routes.CHANGE_PASSWORD);
        return;
      case 'Change Phone Number':
        Get.toNamed(Routes.CHANGE_PHONE_NUMBER);
        return;
      case 'Change Email Address':
        Get.toNamed(Routes.CHANGE_EMAIL);
        return;
      case 'Payment Method':
        Get.toNamed(Routes.PAYMENT_METHOD);
        return;
      case 'About Us':
        Get.toNamed(Routes.ABOUT_US);
        return;
      case 'Privacy Policy':
        _showComingSoon(item.title);
        return;
      case 'Terms & Conditions':
        _showComingSoon(item.title);
        return;
      case 'Contact Us':
        Get.toNamed(Routes.CONTACT_US);
        return;
      case 'Notifications':
        Get.toNamed(Routes.NOTIFICATIONS);
        return;
      default:
        _showComingSoon(item.title);
    }
  }

  void onLogOutTap() {
    Get.offAllNamed(Routes.AUTH_LOGIN);
  }

  void _showComingSoon(String title) {
    Get.snackbar(
      title,
      'This option will be available soon.',
      colorText: AppColors.white,
    );
  }

  @override
  void onClose() {
    oldPassword.dispose();
    newPassword.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Change Password
  Future<void> changePassword() async {
    if (!(changePasswordFormKey.currentState?.validate() ?? false)) {
      return;
    }

    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.changePasswordUrl, {
        "current_password": oldPassword.text.trim(),
        "new_password": newPassword.text.trim(),
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Get.back();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }
}

// List of all the setting model title
class MoreSettingItemModel {
  final String title;
  final String? prefixIcon;
  const MoreSettingItemModel({required this.title, this.prefixIcon});
}

final List<MoreSettingItemModel> settingsItems = const [
  MoreSettingItemModel(
    title: 'Change Password',
    prefixIcon: AppAssets.iconsSettingKey,
  ),
  MoreSettingItemModel(
    title: 'Change Phone Number',
    prefixIcon: AppAssets.iconsSetPhone,
  ),
  MoreSettingItemModel(
    title: 'Change Email Address',
    prefixIcon: AppAssets.iconsEmail,
  ),
];

final List<MoreSettingItemModel> preferenceItems = const [
  MoreSettingItemModel(
    title: 'Payment Method',
    prefixIcon: AppAssets.iconsCreditCard,
  ),
  MoreSettingItemModel(title: 'Notifications', prefixIcon: AppAssets.iconsBell),
];

final List<MoreSettingItemModel> legalItems = const [
  MoreSettingItemModel(title: 'About Us', prefixIcon: AppAssets.iconsInfo),
  MoreSettingItemModel(
    title: 'Privacy Policy',
    prefixIcon: AppAssets.iconsShieldCheck,
  ),
  MoreSettingItemModel(
    title: 'Terms & Conditions',
    prefixIcon: AppAssets.iconsFileText,
  ),
  MoreSettingItemModel(title: 'Contact Us', prefixIcon: AppAssets.iconsEmail),
];
