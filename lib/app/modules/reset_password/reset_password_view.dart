import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'reset_password_controller.dart';
import 'reset_password_binding.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  const ResetPasswordView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ResetPassword')),
      body: const Center(child: Text('ResetPassword View')),
    );
  }
}
