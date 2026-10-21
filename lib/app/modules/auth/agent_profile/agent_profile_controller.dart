import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/util/camera_helper.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class AgentProfileController extends GetxController
    implements CameraOnCompleteListener {
  final formKey = GlobalKey<FormState>();
  final addressFormKey = GlobalKey<FormState>();
  final houseNumberController = TextEditingController();
  final streetController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final postalCodeController = TextEditingController();
  final addressCountryController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final documentType = TextEditingController();

  final agentEmail = TextEditingController();

  final ssnController = TextEditingController();
  DateTime? dateOfBirth;
  late CameraHelper cameraHelper;
  String? uploadImag;
  String? uploadGovermentImg;

  final ApiHelper _apiHelper = ApiHelper.to;

  @override
  void onInit() {
    super.onInit();
    cameraHelper = CameraHelper(this);
  }

  @override
  void onSuccessFile(String file, String fileType, String thumbnail) {
    if (fileType == 'government_document') {
      uploadGovermentImg = file;
    } else {
      uploadImag = file;
    }
    update();
  }

  void submitProfile() {
    if (!_validateProfileFields()) {
      return;
    }
    if ((uploadImag ?? '').isEmpty) {
      _showProfileError('Please select a profile image.');
      return;
    }
    agentCreateProfile();
  }

  bool _validateProfileFields() {
    for (final field in {
      'First Name': firstNameController.text.trim(),
      'Last Name': lastNameController.text.trim(),
    }.entries) {
      final error = _validateTextOnlyField(
        value: field.value,
        fieldName: field.key,
      );
      if (error != null) {
        _showProfileError(error);
        return false;
      }
    }
    final email = agentEmail.text.trim();
    if (email.isEmpty) {
      _showProfileError('Email ${AppStrings.cantBeEmpty}');
      return false;
    }
    if (!GetUtils.isEmail(email)) {
      _showProfileError('Please enter a valid email address.');
      return false;
    }
    if (dateOfBirth == null) {
      _showProfileError('Please select your date of birth.');
      return false;
    }
    if (!RegExp(r'^\d{9}$').hasMatch(ssnController.text.trim())) {
      _showProfileError('Please enter a 9-digit SSN.');
      return false;
    }

    return true;
  }

  String? _validateTextOnlyField({
    required String value,
    required String fieldName,
  }) {
    if (value.isEmpty) {
      return '$fieldName ${AppStrings.cantBeEmpty}';
    } else if (RegExp(r'[0-9]').hasMatch(value)) {
      return '$fieldName cannot contain numbers.';
    }

    return null;
  }

  void _showProfileError(String message) {
    Get.snackbar('Error', message, colorText: AppColors.white);
  }

  String? validateAddressField(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName ${AppStrings.cantBeEmpty}';
    }
    return null;
  }

  String? validatePostalCode(String? value) {
    final requiredError = validateAddressField(value, 'Postal Code');
    if (requiredError != null) return requiredError;
    if (!RegExp(
      r'^[A-Za-z0-9]+(?:[ -][A-Za-z0-9]+)*$',
    ).hasMatch(value!.trim())) {
      return 'Enter a valid postal code.';
    }
    return null;
  }

  void submitAddress() {
    final fields = {
      'House/Flat number': houseNumberController.text,
      'Street / Area / Locality': streetController.text,
      'City': cityController.text,
      'State': stateController.text,
      'Postal Code': postalCodeController.text,
      'Country': addressCountryController.text,
    };
    for (final field in fields.entries) {
      final error = field.key == 'Postal Code'
          ? validatePostalCode(field.value)
          : validateAddressField(field.value, field.key);
      if (error != null) {
        _showProfileError(error);
        return;
      }
    }
    agentAddress();
  }

  @override
  void onClose() {
    houseNumberController.dispose();
    streetController.dispose();
    cityController.dispose();
    stateController.dispose();
    postalCodeController.dispose();
    addressCountryController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    dateOfBirthController.dispose();
    ssnController.dispose();
    super.onClose();
  }

  // Create Profile Call
  Future<void> agentCreateProfile() async {
    final imagePath = uploadImag ?? '';
    if (imagePath.isEmpty || !File(imagePath).existsSync()) {
      _showProfileError('Selected profile image is no longer available.');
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
        'full_name':
            "${lastNameController.text.trim()} ${lastNameController.text.trim()}",
        'date_of_birth': DateFormat('yyyy-MM-dd').format(dateOfBirth!),
        'ssn': ssnController.text.trim(),
        "country": "US",
        "email": agentEmail.text.trim(),
      });
      final response = await _apiHelper.postApi(
        Constants.agentCreateProfileUrl,
        formData,
      );
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      final stripeOnboardingUrl = _stripeOnboardingUrlFromResponse(
        response.body ?? response.bodyString,
      );
      if (stripeOnboardingUrl.isEmpty) {
        _showProfileError('Stripe onboarding URL not found.');
        return;
      }
      Get.toNamed(
        Routes.STRIPE_ONBOARDING,
        arguments: {'url': stripeOnboardingUrl},
      );
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Agent address
  Future<void> agentAddress() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.agentAddressUrl, {
        "house_flat_number": houseNumberController.text.trim(),
        "street_area_locality": streetController.text.trim(),
        "city": cityController.text.trim(),
        "state": stateController.text.trim(),
        "postal_code": postalCodeController.text.trim(),
        "country": addressCountryController.text.trim(),
      });
      CustomLoaders.closeDialog();
      ApiResponse.getResponse(response);
      Get.toNamed(Routes.GOVERNMENT_DOCUMENT);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Agent upload goverment document
  Future<void> govermentDocument() async {
    final imagePath = uploadGovermentImg ?? '';
    if (imagePath.isEmpty || !File(imagePath).existsSync()) {
      _showProfileError('Selected profile image is no longer available.');
      return;
    }
    final imageFile = File(imagePath);
    CustomLoaders.showLoading();
    update();
    try {
      final formData = FormData({
        'document_front': MultipartFile(
          imageFile,
          filename: imageFile.path.split(Platform.pathSeparator).last,
          contentType: _imageContentType(imageFile.path),
        ),
        'document_type': documentType.text.trim(),
      });
      final response = await _apiHelper.postApi(
        Constants.agentGovermentDocUrl,
        formData,
      );
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.DASHBOARD);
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

  String _stripeOnboardingUrlFromResponse(dynamic responseBody) {
    if (responseBody is String) {
      try {
        final decodedBody = jsonDecode(responseBody);
        return _stripeOnboardingUrlFromResponse(decodedBody);
      } on FormatException {
        return '';
      }
    }
    if (responseBody is! Map) return '';
    final data = responseBody['data'];
    if (data is! Map) return '';
    return data['stripe_onboarding_url']?.toString() ?? '';
  }
}
