import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/storage/storage.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ResetPasswordController extends GetxController {
  TextEditingController pswdTextController = TextEditingController();
  TextEditingController confirmPswdTextController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final ApiHelper _apiHelper = ApiHelper.to;

  RxBool isPswdVisible = true.obs;
  RxBool isConfirmPswdVisible = true.obs;

  void updatePasswordVisibility() {
    isPswdVisible.value = !isPswdVisible.value;
  }

  void updateConfirmPasswordVisibility() {
    isConfirmPswdVisible.value = !isConfirmPswdVisible.value;
  }

  // Reset password validation
  bool resetPassowrddValid() {
    return formKey.currentState?.validate() ?? false;
  }

  // Reset password api
  Future<void> resetPasswordCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.resetPasswordUrl, {
        "email": Storage.getValue(Constants.email),
        "password": confirmPswdTextController.text,
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      // Navigate to next screen
      Get.offAllNamed(Routes.LOGIN);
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
