import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/util/camera_helper.dart';
import 'package:sportbetting/app/common/util/validators.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class CreateProfileController extends GetxController
    implements CameraOnCompleteListener {
  final formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final countryController = TextEditingController();
  final emailController = TextEditingController();
  late CameraHelper cameraHelper;
  String? uploadImag;

  final ApiHelper _apiHelper = ApiHelper.to;

  @override
  void onInit() {
    super.onInit();
    cameraHelper = CameraHelper(this);
  }

  @override
  void onSuccessFile(String file, String fileType, String thumbnail) {
    uploadImag = file;
    update();
  }

  String? validateFullName(String? value) {
    if ((value ?? '').trim().isEmpty) {
      return AppStrings.fieldCantBeEmpty;
    }
    return null;
  }

  String? validateCountry(String? value) {
    if ((value ?? '').trim().isEmpty) {
      return AppStrings.fieldCantBeEmpty;
    }
    return null;
  }

  String? validateEmail(String? value) {
    return Validators.validateEmail(value?.trim() ?? '');
  }

  void submitProfile() {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }
    if ((uploadImag ?? '').isEmpty) {
      Get.snackbar(
        'Error',
        'Please select a profile image.',
        colorText: AppColors.white,
      );
      return;
    }
    createProfileCall();
  }

  @override
  void onClose() {
    fullNameController.dispose();
    countryController.dispose();
    emailController.dispose();
    super.onClose();
  }

  // Create Profile Call
  Future<void> createProfileCall() async {
    final imagePath = uploadImag ?? '';
    if (imagePath.isEmpty || !File(imagePath).existsSync()) {
      Get.snackbar(
        'Error',
        'Selected profile image is no longer available.',
        colorText: AppColors.white,
      );
      return;
    }
    final imageFile = File(imagePath);
    CustomLoaders.showLoading();
    update();
    try {
      final formData = FormData({
        'profile_photo': MultipartFile(
          imageFile,
          filename: imageFile.path.split(Platform.pathSeparator).last,
          contentType: _imageContentType(imageFile.path),
        ),
        'full_name': fullNameController.text.trim(),
        'country': countryController.text.trim(),
        'email': emailController.text.trim(),
      });
      final response = await _apiHelper.postApi(
        Constants.createProfileUrl,
        formData,
      );
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.YOUR_FAVOURITE);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  String _imageContentType(String filePath) {
    final extension = filePath.split('.').last.toLowerCase();
    switch (extension) {
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      case 'heic':
      case 'heif':
        return 'image/heic';
      case 'jpg':
      case 'jpeg':
      default:
        return 'image/jpeg';
    }
  }
}
