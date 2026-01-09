import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  TextEditingController emailTextController = TextEditingController();
  TextEditingController pswdTextController = TextEditingController();

  RxBool rememberMe = true.obs;
  RxBool isPswdVisible = true.obs;
  // RxBool rememberMe = true.obs;

  void updateRememberMe(bool val) {
    rememberMe.value = val;
  }

  void updatePasswordVisibility() {
    isPswdVisible.value = !isPswdVisible.value;
  }
}
