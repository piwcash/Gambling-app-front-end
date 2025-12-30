import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'otp_verification_controller.dart';
import 'otp_verification_binding.dart';

class OtpVerificationView extends GetView<OtpVerificationController> {
  const OtpVerificationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OtpVerification')),
      body: const Center(child: Text('OtpVerification View')),
    );
  }
}
