import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/storage/storage.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class OtpVerificationController extends GetxController {
  final TextEditingController otpController = TextEditingController();
  final FocusNode otpFocusNode = FocusNode();
  final ApiHelper _apiHelper = ApiHelper.to;

  /// Called when OTP is completed
  void onOtpCompleted(String otp) {
    debugPrint('OTP Entered: $otp');

    final trimmedOtp = otp.trim();

    if (trimmedOtp.isEmpty) {
      Get.snackbar("OTP Verify", "OTP cannot be empty");
      return;
    }
    if (trimmedOtp.length != 4) {
      Get.snackbar("OTP Verify", "OTP must be 4 digits");
      return;
    }
    if (!RegExp(r'^[0-9]{4}$').hasMatch(trimmedOtp)) {
      Get.snackbar("OTP Verify", "OTP must contain only numbers");
      return;
    }
    verifyOtpCall(trimmedOtp);
  }

  @override
  void onClose() {
    otpController.dispose();
    otpFocusNode.dispose();
    super.onClose();
  }

  // Verify otp api
  Future<void> verifyOtpCall(String? otp) async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.otpVerifyUrl, {
        "email": Storage.getValue(Constants.email),
        "otp": otp,
      });
      final data = ApiResponse.getResponse(response);
      Storage.saveValue(Constants.token, data['token'] ?? '');
      CustomLoaders.closeDialog();
      // Navigate to next screen
      Get.toNamed(Routes.RESET_PASSWORD);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Resend OTP api
  Future<void> resendOtpCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.forgetPasswordUrl, {
        "email": Storage.getValue(Constants.email),
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }
}
