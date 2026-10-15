import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/storage/user_storage.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/modules/select_interface/select_interface_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class OtpVerifyController extends GetxController {
  static const int _otpExpirySeconds = 5 * 60;
  final otpController = TextEditingController();
  final secondsRemaining = _otpExpirySeconds.obs;
  final ApiHelper _apiHelper = ApiHelper.to;
  Timer? _countdownTimer;

  String get codeExpiryText {
    final minutes = secondsRemaining.value ~/ 60;
    final seconds = secondsRemaining.value % 60;
    final time = '$minutes:${seconds.toString().padLeft(2, '0')}';
    return 'Your code will expire in $time.';
  }

  @override
  void onInit() {
    super.onInit();
    startCountdown();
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

  @override
  void onClose() {
    _countdownTimer?.cancel();
    otpController.dispose();
    super.onClose();
  }

  Future<void> resendSignupOtp() async {
    final phoneNumber = UserStorage.getUser()?.data?.phoneNumber ?? "";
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

  // OTP verify Call
  Future<void> otpVerifyCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.verifyOtpUrl, {
        "otp": otpController.text.trim(),
        "phone_number": UserStorage.getUser()?.data?.phoneNumber ?? "",
        "otpType": "signup",
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      final isAgent = Get.isRegistered<SelectInterfaceController>() &&
          Get.find<SelectInterfaceController>().selectedInterface.value == 'Agent';
      Get.toNamed(isAgent ? Routes.AGENT_PROFILE : Routes.CREATE_PROFILE);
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
