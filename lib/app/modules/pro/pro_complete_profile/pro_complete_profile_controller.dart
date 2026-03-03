import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/storage/storage.dart';
import 'package:capturepro/app/common/util/camera_helper.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;

class ProCompleteProfileController extends GetxController
    implements CameraOnCompleteListener {
  TextEditingController fullNameTextController = TextEditingController();
  TextEditingController phoneTextController = TextEditingController();
  TextEditingController experienceTextController = TextEditingController();
  TextEditingController descriptionTextController = TextEditingController();
  // final ApiHelper _apiHelper = ApiHelper.to;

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
      // uploadFile();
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

  // complete Profile APi
  Future<void> completeProfileCall() async {
    try {
      CustomLoaders.showLoading();
      String token = Storage.getValue(Constants.token);
      Dio dio = Dio();
      FormData formData = FormData.fromMap({
        "photo": profileImage.value.isNotEmpty
            ? await MultipartFile.fromFile(
                profileImage.value,
                filename: profileImage.value.split('/').last,
              )
            : null,
        "full_name": fullNameTextController.text,
        "mobile": phoneTextController.text,
        "bio": descriptionTextController.text,
        "experience": experienceTextController.text,
        "dob": "1990-02-02",
      });
      await dio.post(
        "${Constants.baseUrl}${Constants.updateProfileUrl}",
        data: formData,
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.PRO_CREATE_BUSINESS_DETAILS);
      // Get.back();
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
}
