import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/camera_helper.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/modules/widgets/custom_loader.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProLicenseAndInsuranceController extends GetxController
    implements CameraOnCompleteListener {
  TextEditingController licenseNumberController = TextEditingController();
  TextEditingController issuingStateController = TextEditingController();
  TextEditingController expirationDateController = TextEditingController();
  TextEditingController expirationDateInsuranceController =
      TextEditingController();
  TextEditingController insuranceProviderController = TextEditingController();
  TextEditingController policyNumberController = TextEditingController();
  TextEditingController coverageAmountController = TextEditingController();
  TextEditingController liabilityInsuranceExpiryDateController =
      TextEditingController();
  TextEditingController bondProviderController = TextEditingController();
  TextEditingController bondAmountController = TextEditingController();

  final ApiHelper _apiHelper = ApiHelper.to;
  late CameraHelper cameraHelper;
  RxString licenseImg = "".obs;
  RxString insuranceImg = "".obs;
  RxString bondImg = "".obs;
  String? imgLocalPathLicense;
  String? imgLocalPathInsurance;
  String? imgLocalPathBond;
  

  @override
  void onInit() {
    super.onInit();
    cameraHelper = CameraHelper(this);
  }

  @override
  void onSuccessFile(String file, String fileType, String thumbnail) {
    if (fileType == "license") {
      licenseImg.value = file;
      uploadFile(licenseImg.value, "license");
    } else if (fileType == "insurance") {
      insuranceImg.value = file;
      uploadFile(licenseImg.value, "insurance");
    } else if (fileType == "bond") {
      bondImg.value = file;
      uploadFile(licenseImg.value, "Bond");
    }
    update();
  }

  // License & Insurances validation
  bool licenseValidation() {
    if (licenseImg.value.isEmpty) {
      Get.snackbar("Action", "License document image is required");
      return false;
    } else if (licenseNumberController.text.isEmpty) {
      Get.snackbar("Action", "License number is required");
      return false;
    } else if (issuingStateController.text.isEmpty) {
      Get.snackbar("Action", "Issuing state is required");
      return false;
    } else if (insuranceImg.value.isEmpty) {
      Get.snackbar("Action", "Insurance certificate image is required");
      return false;
    } else if (insuranceProviderController.text.isEmpty) {
      Get.snackbar("Action", "Insurance provider is required");
      return false;
    } else if (policyNumberController.text.isEmpty) {
      Get.snackbar("Action", "Policy number is required");
      return false;
    } else if (coverageAmountController.text.isEmpty) {
      Get.snackbar("Action", "Coverage amount is required");
      return false;
    } else if (expirationDateController.text.isEmpty) {
      Get.snackbar("Action", "Expiration date is required");
      return false;
    }
    return true;
  }

  // Upload File Api
  Future<void> uploadFile(String? imagePath, String? type) async {
    FormData formData = FormData({
      "files[]": MultipartFile(imagePath, filename: imagePath!.split('/').last),
    });
    try {
      update();
      final response = await _apiHelper.postApi(Constants.addFileUrl, formData);
      ApiResponse.getResponse(response);
      if (type == "license") {
        imgLocalPathLicense = response.body['files']
            .toString()
            .replaceAll('[', '')
            .replaceAll(']', '');
      } else if (type == "insurance") {
        imgLocalPathInsurance = response.body['files']
            .toString()
            .replaceAll('[', '')
            .replaceAll(']', '');
      } else {
        imgLocalPathBond = response.body['files']
            .toString()
            .replaceAll('[', '')
            .replaceAll(']', '');
      }
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      update();
    }
  }

  // License upload Api
  Future<void> uploadLicenseCall() async {
    try {
      CustomLoaders.showLoading();
      update();
      final body = {
        "documents": [
          {
            "type": "license",
            "issuing_state": issuingStateController.text,
            "number": licenseNumberController.text,
            "expiration_date": expirationDateController.text,
            "file": imgLocalPathLicense,
          },
          {
            "type": "insurance",
            "provider": insuranceProviderController.text,
            "number": policyNumberController.text,
            "expiration_date": expirationDateInsuranceController.text,
            "amount": coverageAmountController.text,
            "file": imgLocalPathInsurance,
          },
          {
            "type": "bond",
            "provider": bondProviderController.text.isEmpty
                ? ""
                : bondProviderController.text,
            "amount": bondAmountController.text.isEmpty
                ? ""
                : bondAmountController.text,
            "file": imgLocalPathBond ?? "",
          },
        ],
      };
      final response = await _apiHelper.postApi(
        Constants.uploadLicenseUrl,
        body,
      );
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      // Navigate routes
      Get.toNamed(Routes.PRO_CREATE_PAYMENT);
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
