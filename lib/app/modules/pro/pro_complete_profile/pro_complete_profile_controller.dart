import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/camera_helper.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProCompleteProfileController extends GetxController
    implements CameraOnCompleteListener {
  TextEditingController fullNameTextController = TextEditingController();
  TextEditingController phoneTextController = TextEditingController();
  TextEditingController experienceTextController = TextEditingController();
  TextEditingController descriptionTextController = TextEditingController();
  final ApiHelper _apiHelper = ApiHelper.to;

  final completeYourProfileKey = GlobalKey<FormState>();
  late CameraHelper cameraHelper;
  RxString profileImage = "".obs;
  String? imgLocalPath;

  @override
  void onInit() {
    super.onInit();
    cameraHelper = CameraHelper(this);
  }

  @override
  void onSuccessFile(String file, String fileType, String thumbnail) {
    profileImage.value = file;
    if (profileImage.value.isNotEmpty) {
      uploadFile();
    }
    update();
  }

  // Complete your profile validation
  bool updateProfileValid() {
    if (profileImage.value.isEmpty) {
      Get.snackbar("Error", "Profile image is required");
      return false;
    }
    final isFormValid =
        completeYourProfileKey.currentState?.validate() ?? false;
    if (!isFormValid) return false;
    return true;
  }

  // Upload File Api
  Future<void> uploadFile() async {
    FormData formData = FormData({
      "files[]": MultipartFile(
        profileImage.value,
        filename: profileImage.value.split('/').last,
      ),
    });
    try {
      update();
      final response = await _apiHelper.postApi(Constants.addFileUrl, formData);
      ApiResponse.getResponse(response);
      imgLocalPath = response.body['files']
          .toString()
          .replaceAll('[', '')
          .replaceAll(']', '');
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      update();
    }
  }

  // Complete your profile Api
  Future<void> completeProfileCall() async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.updateProfileUrl, {
        "photo": imgLocalPath,
        "full_name": fullNameTextController.text,
        "mobile": phoneTextController.text,
        "bio": descriptionTextController.text,
        "experience": experienceTextController.text,
        "dob": "1990-02-02",
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      // Navigate routes
      Get.toNamed(Routes.PRO_CREATE_BUSINESS_DETAILS);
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
