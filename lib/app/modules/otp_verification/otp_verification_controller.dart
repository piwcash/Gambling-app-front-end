import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class OtpVerificationController extends GetxController {
  final TextEditingController otpController = TextEditingController();
  final FocusNode otpFocusNode = FocusNode();

  /// Called when OTP is completed
  void onOtpCompleted(String otp) {
    debugPrint('OTP Entered: $otp');

    // Example validation
    if (otp.length == 4) {
      verifyOtp(otp);
    }
  }

  /// Clear OTP manually
  void clearOtp() {
    otpController.clear();
    otpFocusNode.requestFocus();
  }

  void verifyOtp(String otp) {
    // API call / validation logic here
  }

  @override
  void onClose() {
    otpController.dispose();
    otpFocusNode.dispose();
    super.onClose();
  }
}
