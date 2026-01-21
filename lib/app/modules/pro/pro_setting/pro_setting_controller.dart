import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProSettingController extends GetxController {
  final oldPasswordCtr = TextEditingController();
  final newPasswordCtr = TextEditingController();
  final confirmPasswordCtr = TextEditingController();

  RxBool oldPasswordVisible = true.obs;
  RxBool newPasswordVisible = true.obs;
  RxBool confirmPasswordVisible = true.obs;

  void oldPasswordVisibility() {
    oldPasswordVisible.value = !oldPasswordVisible.value;
    update();
  }

  void newPasswordVisibility() {
    update();
    newPasswordVisible.value = !newPasswordVisible.value;
  }

  void confirmPasswordVisibility() {
    update();
    confirmPasswordVisible.value = !confirmPasswordVisible.value;
  }
}
