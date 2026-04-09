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
  final phoneNumberUp = TextEditingController();
  final addressUp = TextEditingController();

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
  RxString portfolioImage = "".obs;
  RxString profileImage = "".obs;
  String? imgLocalPath;
  RxString networkProfileImage = "".obs;
  late VoidCallback _phoneListener;
  String? imagesPortfolio;

  @override
  void onInit() {
    super.onInit();
    cameraHelper = CameraHelper(this);
    getProfileApi();
    // Initial country code listener
    _phoneListener = () {
      if (!phoneNumberUp.text.startsWith("+1 ")) {
        phoneNumberUp.text = "+1 ";
        phoneNumberUp.selection = TextSelection.fromPosition(
          TextPosition(offset: phoneNumberUp.text.length),
        );
      }
    };

    phoneNumberUp.addListener(_phoneListener);
    final user = UserStorage.getUser();
    if (user != null) {
      emaiCtr.text = user.data!.email ?? '';
      update();
    }
  }

  @override
  void onSuccessFile(String file, String fileType, String thumbnail) {
    if (fileType == "portfolio") {
      addPortfolioCall(files: file);
    } else {
      selectUpdateImg.value = file;
    }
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

  /* *************  Starting api call  *********/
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

  // Update profiles Api
  Future<void> updateProfileCall() async {
    try {
      CustomLoaders.showLoading();
      String token = Storage.getValue(Constants.token);
      Dio dio = Dio();
      FormData proDataForm = FormData.fromMap({
        "photo": selectUpdateImg.value.isNotEmpty
            ? await MultipartFile.fromFile(
                selectUpdateImg.value,
                filename: selectUpdateImg.value.split('/').last,
              )
            : null,
        "address_line_1": firstLocationUp.text,
        "address_line_2": secondLocationUp.text,
        "full_name": fullNameUp.text,
      });
      FormData customerForm = FormData.fromMap({
        "photo": selectUpdateImg.value.isNotEmpty
            ? await MultipartFile.fromFile(
                selectUpdateImg.value,
                filename: selectUpdateImg.value.split('/').last,
              )
            : null,
        "location": addressUp.text,
        "mobile": phoneNumberUp.text,
        "full_name": fullNameUp.text,
      });
      await dio.post(
        "${Constants.baseUrl}${Constants.updateProfileUrl}",
        data: Storage.getValue(Constants.role) == Roles.customer.name
            ? customerForm
            : proDataForm,
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      CustomLoaders.closeDialog();
      Get.back();
      getProfileApi();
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
    if (selectUpdateImg.value.isNotEmpty) {
      return FileImage(File(selectUpdateImg.value));
    }
    if (networkProfileImage.value.isNotEmpty) {
      return NetworkImage(networkProfileImage.value);
    }
    return null;
  }

  void updateProfileInital() {
    if (profileModel?.data != null) {
      final data = profileModel!.data!;
      if (data.photo != null && data.photo!.isNotEmpty) {
        networkProfileImage.value =
            "${Constants.profilePhotoPathUrl}/${data.photo}";
      }
      emailUp.text = data.email ?? "";
      fullNameUp.text = data.fullName ?? "";
      firstLocationUp.text = data.addressLine1 ?? "";
      secondLocationUp.text = data.addressLine2 ?? "";
      addressUp.text = data.location ?? "";
      String apiPhone = data.mobile ?? "";
      if (apiPhone.isNotEmpty) {
        phoneNumberUp.removeListener(_phoneListener);
        phoneNumberUp.text = apiPhone;
        phoneNumberUp.selection = TextSelection.fromPosition(
          TextPosition(offset: phoneNumberUp.text.length),
        );
        phoneNumberUp.addListener(_phoneListener);
      }
    }
  }

  // Add Portfolio API
  Future<void> addPortfolioCall({String? files}) async {
    try {
      CustomLoaders.showLoading();
      String token = Storage.getValue(Constants.token);
      Dio dio = Dio();
      FormData proDataForm = FormData.fromMap({
        "images[]": files!.isNotEmpty
            ? await MultipartFile.fromFile(
                files,
                filename: files.split('/').last,
              )
            : null,
      });
      await dio.post(
        "${Constants.baseUrl}${Constants.addPortfolioUrl}",
        data: proDataForm,
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      CustomLoaders.closeDialog();
      getProfileApi();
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

  // Payment Tracking Call
  Future<void> paymentTrackingCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.paymentTrackingUrl, {
        "pageNo": "",
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.PAYMENT_TRANSACTION);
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
