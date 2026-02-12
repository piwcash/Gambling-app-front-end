import 'dart:io';
import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/storage/storage.dart';
import 'package:capturepro/app/common/util/enums.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/signup_model.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  TextEditingController emailTextController = TextEditingController();
  TextEditingController pswdTextController = TextEditingController();
  TextEditingController confirmPswdTextController = TextEditingController();
  RxBool isPswdVisible = true.obs;
  RxBool isConfirmPswdVisible = true.obs;
  final formKey = GlobalKey<FormState>();
  final ApiHelper _apiHelper = ApiHelper.to;

  bool acceptTerms = false;
  bool receiveEmails = false;

  void updatePasswordVisibility() {
    isPswdVisible.value = !isPswdVisible.value;
  }

  void updateConfirmPasswordVisibility() {
    isConfirmPswdVisible.value = !isConfirmPswdVisible.value;
  }

  // User signup validation
  bool validateSignup() {
    if (!(formKey.currentState?.validate() ?? false)) {
      return false;
    }
    if (!acceptTerms) {
      Get.snackbar(
        "Terms Required",
        "Please accept Terms & Conditions to continue",
      );
      return false;
    }
    if (!receiveEmails) {
      Get.snackbar("Receive Email", "User agreed to receive email alerts");
    }

    return true;
  }

  // User signup api
  Future<void> signupUser() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.signupUrl, {
        "email": emailTextController.text,
        "password": pswdTextController.text,
        "device_type": Platform.isAndroid ? "android" : "ios",
        "device_token": "",
        "role": Storage.getValue(Constants.role) == Roles.pro.name
            ? "provider"
            : "user",
        "email_alerts": "0",
      });
      final data = ApiResponse.getResponse(response);
      // Save user model
      final signupModel = SignupModel.fromJson(data);
      Storage.saveValue(Constants.token, signupModel.token ?? '');

      await Storage.saveValue('signup_data', signupModel.toJson());
      // Close loader BEFORE navigation
      CustomLoaders.closeDialog();
      // Navigate to next screen
      Get.toNamed(Routes.CUSTOMER_BOTTOM_NAVBAR);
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
