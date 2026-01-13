import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProSignupController extends GetxController {  TextEditingController emailTextController = TextEditingController();
  TextEditingController pswdTextController = TextEditingController();
  TextEditingController confirmPswdTextController = TextEditingController();
  RxBool isPswdVisible = true.obs;
  RxBool isConfirmPswdVisible = true.obs;

  void updatePasswordVisibility() {
    isPswdVisible.value = !isPswdVisible.value;
  }

  void updateConfirmPasswordVisibility() {
    isConfirmPswdVisible.value = !isConfirmPswdVisible.value;
  }
}
