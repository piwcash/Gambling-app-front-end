import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/storage/storage.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class ForgotController extends GetxController {
  static const int _otpExpirySeconds = 5 * 60;
  final formKey = GlobalKey<FormState>();
  final updatePasswordFormKey = GlobalKey<FormState>();
  final phoneNumberController = TextEditingController();
  final otpController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final obscurePassword = true.obs;
  final obscureConfirmPassword = true.obs;
  final secondsRemaining = _otpExpirySeconds.obs;
  final ApiHelper _apiHelper = ApiHelper.to;
  Timer? _countdownTimer;

  String get codeExpiryText {
    final minutes = secondsRemaining.value ~/ 60;
    final seconds = secondsRemaining.value % 60;
    final time = '$minutes:${seconds.toString().padLeft(2, '0')}';

    return 'Your code will expire in $time.';
  }

  void startCountdown() {
    _countdownTimer?.cancel();
    secondsRemaining.value = _otpExpirySeconds;
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value <= 1) {
        secondsRemaining.value = 0;
        timer.cancel();
        return;
      }

      secondsRemaining.value--;
    });
  }

  void togglePasswordVisibility() {
    obscurePassword.toggle();
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.toggle();
  }

  void submitForgotPassword() {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }
    forgotPassword();
  }

  @override
  void onClose() {
    _countdownTimer?.cancel();
    phoneNumberController.dispose();
    otpController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Forgot Password
  Future<void> forgotPassword() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.forgotPasswordUrl, {
        "phone_number": phoneNumberController.text.trim(),
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Storage.saveValue(Constants.phoneNumber, phoneNumberController.text);
      startCountdown();
      Get.toNamed(Routes.VERIFICATIONCODE);
      phoneNumberController.clear();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  Future<void> resendForgotPasswordOtp() async {
    final phoneNumber =
        Storage.getValue(Constants.phoneNumber)?.toString() ?? "";

    if (phoneNumber.isEmpty) {
      Get.snackbar(
        "Error",
        "Phone number not found",
        colorText: AppColors.white,
      );
      return;
    }

    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.forgotPasswordUrl, {
        "phone_number": phoneNumber,
      });
      ApiResponse.getResponse(response);
      otpController.clear();
      startCountdown();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  Future<void> submitOtp() async {
    if (otpController.text.trim().length != 4) {
      Get.snackbar(
        'Error',
        AppStrings.otpValidation,
        colorText: AppColors.white,
      );
      return;
    }

    await otpVerifyCall();
  }

  // OTP verify Call
  Future<void> otpVerifyCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.verifyOtpUrl, {
        "otp": otpController.text.trim(),
        "phone_number": Storage.getValue(Constants.phoneNumber) ?? "",
        "otpType": "forgot_password",
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.UPDATE_PASSWORD);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  void submitUpdatePassword() {
    if (!(updatePasswordFormKey.currentState?.validate() ?? false)) {
      return;
    }
    resetPassowrd();
  }

  // Update Password And Reset Password Call
  Future<void> resetPassowrd() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.resetPasswordUrl, {
        "phone_number": Storage.getValue(Constants.phoneNumber) ?? "",
        "password": confirmPasswordController.text,
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.PASSWORD_CHANGE_SUCCESS);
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
