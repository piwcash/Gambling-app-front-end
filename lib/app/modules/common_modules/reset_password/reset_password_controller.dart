import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ResetPasswordController extends GetxController {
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
