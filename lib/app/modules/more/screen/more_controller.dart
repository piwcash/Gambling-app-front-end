import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common/storage/storage.dart';
import 'package:sportbetting/app/common/util/camera_helper.dart';
import 'package:sportbetting/app/common/util/validators.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/notification_list_model.dart';
import 'package:sportbetting/app/models/profile_model.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class MoreController extends GetxController
    implements CameraOnCompleteListener {
  final changePasswordFormKey = GlobalKey<FormState>();
  final contactUsFormKey = GlobalKey<FormState>();
  final oldPassword = TextEditingController();
  final newPassword = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final changePhoneNumber = TextEditingController();
  final changeCountry = TextEditingController();
  final changeEmail = TextEditingController();
  final editProfileName = TextEditingController();
  final editProfileCountry = TextEditingController();
  final contactUsFullname = TextEditingController();
  final contactUsEmail = TextEditingController();
  final contactUsSubject = TextEditingController();
  final contactUsMessage = TextEditingController();
  final obscureOldPassword = true.obs;
  final obscureNewPassword = true.obs;
  final obscureConfirmPassword = true.obs;
  final ApiHelper _apiHelper = ApiHelper.to;
  String? uploadImag;
  late CameraHelper cameraHelper;
  bool isLoadProfile = false;
  ProfileModel? profileModel;
  NotificationListModel? notificationListModel;

  @override
  void onInit() {
    super.onInit();
    cameraHelper = CameraHelper(this);
  }

  void onMoreViewOpened() {
    if (isLoadProfile) return;
    fetchProfile();
  }

  Future<void> onContactUsOpened() async {
    if (profileModel == null && !isLoadProfile) {
      await fetchProfile();
    }
    _setContactUsProfileFields();
  }

  Future<void> onEditProfileOpened() async {
    if (profileModel == null && !isLoadProfile) {
      await fetchProfile();
    }
    _setEditProfileFields();
  }

  void _setContactUsProfileFields() {
    final fullName = profileModel?.data?.fullName?.trim() ?? '';
    final email = profileModel?.data?.email?.trim() ?? '';
    if (fullName.isNotEmpty) {
      contactUsFullname.text = fullName;
    }
    if (email.isNotEmpty) {
      contactUsEmail.text = email;
    }
  }

  void _setEditProfileFields() {
    final fullName = profileModel?.data?.fullName?.trim() ?? '';
    final country = profileModel?.data?.country?.trim() ?? '';

    if (fullName.isNotEmpty) {
      editProfileName.text = fullName;
    }
    if (country.isNotEmpty) {
      editProfileCountry.text = country;
    }
  }

  @override
  void onSuccessFile(String file, String fileType, String thumbnail) {
    uploadImag = file;
    update();
  }

  void toggleOldPasswordVisibility() {
    obscureOldPassword.toggle();
  }

  void toggleNewPasswordVisibility() {
    obscureNewPassword.toggle();
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.toggle();
  }

  void onSettingItemTap(MoreSettingItemModel item) {
    switch (item.title) {
      case 'Change Password':
        Get.toNamed(Routes.CHANGE_PASSWORD);
        return;
      case 'Payment Method':
        Get.toNamed(Routes.PAYMENT_METHOD);
        return;
      case 'About Us':
        Get.toNamed(Routes.ABOUT_US);
        return;
      case 'Privacy Policy':
        Get.toNamed(Routes.PRIVACY_POLICY);
        return;
      case 'Terms & Conditions':
        Get.toNamed(Routes.TERM_CONDITION);
        return;
      case 'Contact Us':
        Get.toNamed(Routes.CONTACT_US);
        return;
      case 'Notifications':
        notificationList();
        return;
      default:
        _showComingSoon(item.title);
    }
  }

  void _showComingSoon(String title) {
    Get.snackbar(
      title,
      'This option will be available soon.',
      colorText: AppColors.white,
    );
  }

  @override
  void onClose() {
    oldPassword.dispose();
    newPassword.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Fetch Profile  Call
  Future<void> fetchProfile() async {
    isLoadProfile = true;
    update();
    try {
      final response = await _apiHelper.getApi(Constants.fetchProfileUrl);
      ApiResponse.getResponse(response);
      profileModel = ProfileModel.fromJson(response.body);
      await Storage.saveValue('signup_data', profileModel!.toJson());
      isLoadProfile = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isLoadProfile = false;
      update();
    }
  }

  // Logout Call
  Future<void> onLogOutTap() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.logoutUrl, {});
      ApiResponse.getResponse(response);
      await Storage.clearStorage();
      CustomLoaders.closeDialog();
      Get.offAllNamed(Routes.AUTH_LOGIN);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Update And Edit Profile
  Future<void> updateProfileCall() async {
    if (!_validateEditProfileFields()) {
      return;
    }

    final imagePath = uploadImag ?? '';
    if (imagePath.isNotEmpty && !File(imagePath).existsSync()) {
      _showEditProfileError('Selected profile image is no longer available.');
      return;
    }

    CustomLoaders.showLoading();
    update();
    try {
      final Map<String, dynamic> data = {
        'full_name': editProfileName.text.trim(),
        'country': editProfileCountry.text.trim(),
      };
      if (imagePath.isNotEmpty) {
        final imageFile = File(imagePath);
        data['profile_photo'] = MultipartFile(
          imageFile,
          filename: imageFile.path.split(Platform.pathSeparator).last,
          contentType: _imageContentType(imageFile.path),
        );
      } else {
        data['profile_photo'] = "";
      }
      final formData = FormData(data);
      final response = await _apiHelper.postApi(
        Constants.updateProfileUrl,
        formData,
      );
      ApiResponse.getResponse(response);
      Storage.saveValue(Constants.userName, editProfileName.text.trim());
      CustomLoaders.closeDialog();
      fetchProfile();
      Get.back();
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  bool _validateEditProfileFields() {
    final nameError = _validateTextOnlyField(
      value: editProfileName.text.trim(),
      fieldName: 'Full Name',
    );
    if (nameError != null) {
      _showEditProfileError(nameError);
      return false;
    }

    final countryError = _validateTextOnlyField(
      value: editProfileCountry.text.trim(),
      fieldName: 'Country',
    );
    if (countryError != null) {
      _showEditProfileError(countryError);
      return false;
    }

    return true;
  }

  String? _validateTextOnlyField({
    required String value,
    required String fieldName,
  }) {
    if (value.isEmpty) {
      return "$fieldName can't be empty.";
    } else if (RegExp(r'[0-9]').hasMatch(value)) {
      return '$fieldName cannot contain numbers.';
    }

    return null;
  }

  void _showEditProfileError(String message) {
    Get.snackbar('Error', message, colorText: AppColors.white);
  }

  // Change Password
  Future<void> changePassword() async {
    if (!(changePasswordFormKey.currentState?.validate() ?? false)) {
      return;
    }
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.changePasswordUrl, {
        "current_password": oldPassword.text.trim(),
        "new_password": newPassword.text.trim(),
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Get.back();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Contact US
  Future<void> contactUsCall() async {
    if (!_validateContactUsFields()) {
      return;
    }

    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.contactUsUrl, {
        "subject": contactUsSubject.text.trim(),
        "message": contactUsMessage.text.trim(),
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      contactUsSubject.clear();
      contactUsMessage.clear();
      Get.back();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Notification listing
  Future<void> notificationList() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.getApi(Constants.notificationListUrl);
      ApiResponse.getResponse(response);
      notificationListModel = NotificationListModel.fromJson(response.body);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.NOTIFICATIONS);
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  bool _validateContactUsFields() {
    final email = contactUsEmail.text.trim();
    final subject = contactUsSubject.text.trim();
    final message = contactUsMessage.text.trim();
    final emailError = Validators.validateEmail(email);

    if (emailError != null) {
      _showContactUsError(emailError);
      return false;
    }
    if (subject.isEmpty) {
      _showContactUsError("Subject can't be empty.");
      return false;
    } else if (subject.length < 3) {
      _showContactUsError('Subject must be at least 3 characters long.');
      return false;
    }
    if (message.isEmpty) {
      _showContactUsError("Message can't be empty.");
      return false;
    } else if (message.length < 10) {
      _showContactUsError('Message must be at least 10 characters long.');
      return false;
    }

    return true;
  }

  void _showContactUsError(String message) {
    Get.snackbar('Error', message, colorText: AppColors.white);
  }
}

// Image formate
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

// List of all the setting model title
class MoreSettingItemModel {
  final String title;
  final String? prefixIcon;
  const MoreSettingItemModel({required this.title, this.prefixIcon});
}

final List<MoreSettingItemModel> settingsItems = const [
  MoreSettingItemModel(
    title: 'Change Password',
    prefixIcon: AppAssets.iconsSettingKey,
  ),
];

final List<MoreSettingItemModel> preferenceItems = const [
  MoreSettingItemModel(
    title: 'Payment Method',
    prefixIcon: AppAssets.iconsCreditCard,
  ),
  MoreSettingItemModel(title: 'Notifications', prefixIcon: AppAssets.iconsBell),
];

final List<MoreSettingItemModel> legalItems = const [
  MoreSettingItemModel(title: 'About Us', prefixIcon: AppAssets.iconsInfo),
  MoreSettingItemModel(
    title: 'Privacy Policy',
    prefixIcon: AppAssets.iconsShieldCheck,
  ),
  MoreSettingItemModel(
    title: 'Terms & Conditions',
    prefixIcon: AppAssets.iconsFileText,
  ),
  MoreSettingItemModel(title: 'Contact Us', prefixIcon: AppAssets.iconsEmail),
];
