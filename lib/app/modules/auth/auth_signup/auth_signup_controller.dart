import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/storage/storage.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/sign_up_model.dart';
import 'package:sportbetting/app/modules/select_interface/select_interface_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class AuthSignupController extends GetxController {
  String get userType => Get.isRegistered<SelectInterfaceController>()
      ? Get.find<SelectInterfaceController>().selectedInterface.value
      : 'User';

  final formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final obscurePassword = true.obs;
  final obscureConfirmPassword = true.obs;
  final acceptTerms = false.obs;
  final allowTwilioOtp = false.obs;

  final ApiHelper _apiHelper = ApiHelper.to;

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  void toggleAcceptTerms(bool value) {
    acceptTerms.value = value;
  }

  void clearTextFields() {
    phoneController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
  }

  Future<void> submitSignup() async {
    if (!_validateSignupFields()) {
      return;
    }
    if (!acceptTerms.value) {
      Get.snackbar(
        'Error',
        'Please accept the ${AppStrings.termsConditions} and ${AppStrings.privacyPolicy}.',
        colorText: AppColors.white,
      );
      return;
    }

    if (!allowTwilioOtp.value) {
      Get.snackbar(
        'Error',
        'Please agree to receive SMS/text messages for OTP verification.',
        colorText: AppColors.white,
      );
      return;
    }

    await signupUser();
  }

  bool _validateSignupFields() {
    final phoneNumber = phoneController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();
    final phoneError = _validatePhoneNumber(phoneNumber);
    if (phoneError != null) {
      showSignupError(phoneError);
      return false;
    }

    final passwordError = validateSignupPassword(password);
    if (passwordError != null) {
      showSignupError(passwordError);
      return false;
    }

    if (confirmPassword.isEmpty) {
      showSignupError(
        '${AppStrings.confirmPassword} ${AppStrings.cantBeEmpty}',
      );
      return false;
    }

    if (confirmPassword != password) {
      showSignupError(AppStrings.confirmPasswordValidation);
      return false;
    }

    return true;
  }

  String? _validatePhoneNumber(String value) {
    if (value.isEmpty) {
      return 'Phone number ${AppStrings.cantBeEmpty}';
    } else if (value.length != 10 || !GetUtils.isNumericOnly(value)) {
      return AppStrings.enterValidNumber;
    }

    return null;
  }

  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Signup api
  Future<void> signupUser() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.signupUrl, {
        "phone_number": phoneController.text.trim(),
        "password": passwordController.text.trim(),
        "is_term_condition_accepted": acceptTerms.value == true ? "1" : "0",
        "is_otp_accepted": allowTwilioOtp.value == true ? "1" : "0",
        "device_type": Platform.isAndroid ? "android" : "ios",
        "device_token": Storage.getValue(Constants.fcmToken),
        "role": userType.toLowerCase(),
      });
      final data = ApiResponse.getResponse(response);
      // Save user model
      final signupModel = SignupModel.fromJson(data);
      Storage.saveValue(Constants.token, signupModel.token ?? '');
      await Storage.saveValue('signup_data', signupModel.toJson());
      clearTextFields();
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.OTP_VERIFY);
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
