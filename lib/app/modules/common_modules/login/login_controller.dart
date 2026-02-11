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
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  TextEditingController emailTextController = TextEditingController();
  TextEditingController pswdTextController = TextEditingController();

  RxBool rememberMe = true.obs;
  RxBool isPswdVisible = true.obs;
  final formKey = GlobalKey<FormState>();

  final ApiHelper _apiHelper = ApiHelper.to;

  void updateRememberMe(bool val) {
    rememberMe.value = val;
  }

  void updatePasswordVisibility() {
    isPswdVisible.value = !isPswdVisible.value;
  }

  // Login validation
  bool validateForm() {
    return formKey.currentState?.validate() ?? false;
  }

  // Common login api
  Future<void> loginCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.loginUrl, {
        "email": emailTextController.text,
        "password": pswdTextController.text,
        "device_type": Platform.isAndroid ? "android" : "ios",
        "device_token": "",
        "role": (Storage.getValue(Constants.role) == Roles.pro.name)
            ? "provider"
            : "user",
      });
      final data = ApiResponse.getResponse(response);
      // Save user model
      final signupModel = SignupModel.fromJson(data);
      Storage.saveValue(Constants.token, signupModel.token ?? '');
      await Storage.saveValue('signup_data', signupModel.toJson());
      // Close loader BEFORE navigation
      CustomLoaders.closeDialog();

      // Navigate to next screen
      if (Storage.getValue(Constants.role) == Roles.pro.name) {
        Get.toNamed(Routes.PRO_BOTTOM_NAVBAR);
      } else {
        Get.toNamed(Routes.CUSTOMER_BOTTOM_NAVBAR);
      }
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
