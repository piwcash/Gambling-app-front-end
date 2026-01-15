import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProSignupController extends GetxController {
  TextEditingController emailTextController = TextEditingController();
  TextEditingController pswdTextController = TextEditingController();
  TextEditingController confirmPswdTextController = TextEditingController();
  RxBool isPswdVisible = true.obs;
  RxBool isConfirmPswdVisible = true.obs;

  RxBool rememberMe = true.obs;

  void updatePasswordVisibility() {
    isPswdVisible.value = !isPswdVisible.value;
  }

  void updateRememberMe() {
    rememberMe.value = !rememberMe.value;
  }

  void updateConfirmPasswordVisibility() {
    isConfirmPswdVisible.value = !isConfirmPswdVisible.value;
  }
}
