import 'dart:io';

import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/storage/get_storage.dart';
import 'package:capturepro/app/common/storage/storage.dart';
import 'package:capturepro/app/common/util/camera_helper.dart';
import 'package:capturepro/app/common/util/enums.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/get_profile_model.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Response, FormData, MultipartFile;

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
  RxString profileImage = "".obs;
  String? imgLocalPath;

  @override
  void onInit() {
    super.onInit();
    cameraHelper = CameraHelper(this);
    getProfileApi();
    final user = UserStorage.getUser();
    if (user != null) {
      emaiCtr.text = user.data!.email ?? '';
      update();
    }
  }

  @override
  void onSuccessFile(String file, String fileType, String thumbnail) {
    selectUpdateImg.value = file;
    // uploadFile(selectUpdateImg.value);

    update();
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

  /* ***********  All validation section *********** */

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
    // Image validation: allow if user has an existing photo
    final hasImage =
        selectUpdateImg.value.isNotEmpty ||
        (profileModel?.data?.photo != null &&
            profileModel!.data!.photo!.isNotEmpty);

    if (!hasImage) {
      Get.snackbar("Error", "Profile image is required");
      return false;
    }
    // Form validation
    final isFormValid = updateProfileKey.currentState?.validate() ?? false;
    if (!isFormValid) return false;

    return true;
  }

  /* *************  Starting api call     *********/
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
      updateProfileInital();
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadProfile = false;
      update();
    }
  }

  // Update profiles APi
  Future<void> updateProfileCall() async {
    try {
      CustomLoaders.showLoading();
      String token = Storage.getValue(Constants.token);
      Dio dio = Dio();
      FormData formData = FormData.fromMap({
        "photo": selectUpdateImg.value.isNotEmpty
            ? await MultipartFile.fromFile(
                selectUpdateImg.value,
                filename: selectUpdateImg.value.split('/').last,
              )
            : null,
        "address_line_1": firstLocationUp.text,
        "address_line_2": secondLocationUp.text,
      });
      await dio.post(
        "${Constants.baseUrl}${Constants.updateProfileUrl}",
        data: formData,
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      CustomLoaders.closeDialog();
      Get.back();
    } on DioException catch (e) {
      CustomLoaders.closeDialog();
      Get.snackbar(
        "Error",
        e.response?.data.toString() ?? e.message ?? "Error",
      );
    } catch (e) {
      CustomLoaders.closeDialog();
      Get.snackbar("Error", e.toString());
    }
  }

  // Show Image Handler
  ImageProvider? get profileImageShow {
    // Local selected image
    if (selectUpdateImg.value.isNotEmpty) {
      return FileImage(File(selectUpdateImg.value));
    }
    // Profile photo from API
    final photo = profileModel?.data?.photo;
    if (photo != null && photo.isNotEmpty) {
      return NetworkImage("${Constants.profilePhotoPathUrl}/$photo");
    }
    return null;
  }

  void updateProfileInital() {
    if (profileModel != null && profileModel!.data != null) {
      emailUp.text = profileModel!.data!.email ?? "";
      fullNameUp.text = profileModel!.data!.fullName ?? "";
      firstLocationUp.text = profileModel!.data!.addressLine1 ?? "";
      secondLocationUp.text = profileModel!.data!.addressLine2 ?? "";
      update();
    }
  }
}
