import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/storage/get_storage.dart';
import 'package:capturepro/app/common/storage/storage.dart';
import 'package:capturepro/app/common/util/camera_helper.dart';
import 'package:capturepro/app/common/util/enums.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/get_profile_model.dart';
import 'package:capturepro/app/models/signup_model.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProSettingController extends GetxController
    implements CameraOnCompleteListener {
  // Changes password
  final oldPasswordCtr = TextEditingController();
  final newPasswordCtr = TextEditingController();
  final confirmPasswordCtr = TextEditingController();

  // Update Profiles
  final fullNameUp = TextEditingController();
  final emailUp = TextEditingController();
  final firstLocationUp = TextEditingController();
  final secondLocationUp = TextEditingController();

  // Contact Us
  final emaiCtr = TextEditingController();
  final subjectCtr = TextEditingController();
  final messageCtr = TextEditingController();

  final contactUsFormKey = GlobalKey<FormState>();
  final changePasswordKey = GlobalKey<FormState>();
  final updateProfileKey = GlobalKey<FormState>();

  RxBool oldPasswordVisible = true.obs;
  RxBool newPasswordVisible = true.obs;
  RxBool confirmPasswordVisible = true.obs;
  late CameraHelper cameraHelper;
  final ApiHelper _apiHelper = ApiHelper.to;
  bool isLoadProfile = false;
  GetProfileModel? profileModel;
  RxString selectUpdateImg = "".obs;

  @override
  void onInit() {
    super.onInit();
    cameraHelper = CameraHelper(this);
    getProfileApi();
    final user = UserStorage.getUser();
    if (user != null) {
      emaiCtr.text = user.data!.email ?? '';
      // update profile
      updateProfileInital(user);
      update();
    }
  }

  @override
  void onSuccessFile(String file, String fileType, String thumbnail) {
    selectUpdateImg.value = file;
    update();
  }

  // Update profile value initial
  void updateProfileInital(SignupModel? model) {
    emailUp.text = model!.data!.email ?? "";
  }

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

  // Contact Us Validation
  bool contactUsValidation() {
    return contactUsFormKey.currentState?.validate() ?? false;
  }

  // Change password validation
  bool changePasswordValidation() {
    return changePasswordKey.currentState?.validate() ?? false;
  }

  // Update profile Validation
  bool updateProfileValid() {
    // Image validation
    if (selectUpdateImg.value.isEmpty) {
      Get.snackbar("Error", "Profile image is required");
      return false;
    }
    final isFormValid = updateProfileKey.currentState?.validate() ?? false;
    if (!isFormValid) return false;
    return true;
  }

  // Contact Us Api
  Future<void> contactUsCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.contactUsUrl, {
        "email": emaiCtr.text,
        "subject": subjectCtr.text,
        "message": messageCtr.text,
        "type": Storage.getValue(Constants.role) == Roles.pro.name
            ? "provider"
            : "user",
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Get.back();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Change Password Api
  Future<void> changePasswordCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.changePasswordUrl, {
        "current_password": oldPasswordCtr.text,
        "password": newPasswordCtr.text,
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Get.back();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Logout Api
  Future<void> logOutApi() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.logoutUrl, {});
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      await Storage.clearStorage();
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

  // Fetch Get Profile Api
  Future<void> getProfileApi() async {
    try {
      isLoadProfile = true;
      update();
      final response = await _apiHelper.getApi(Constants.getProfileUrl);
      ApiResponse.getResponse(response);
      profileModel = GetProfileModel.fromJson(response.body);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadProfile = false;
      update();
    }
  }

  // Update profile Api
  Future<void> updateProfileCall() async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.updateProfileUrl, {});
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Get.back();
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
