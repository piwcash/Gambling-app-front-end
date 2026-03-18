import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/pro_agreement_detail_model.dart';
import 'package:capturepro/app/models/pro_agreement_list_model.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';
import '../../../common/constants.dart';
import '../../widgets/custom_loader.dart';
import 'dart:ui' as ui;
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class ProAgreementController extends GetxController {
  final ApiHelper _apiHelper = ApiHelper.to;
  final selectedIndex = 0.obs;
  bool acceptTerms = false;
  bool paymentTerms = false;
  bool legalBinding = false;
  final GlobalKey<SfSignaturePadState> signaturePadKey =
      GlobalKey<SfSignaturePadState>();
  ProAgreementDetailModel? proAgreementDetail;
  ProAgreementListModel? proAgreementListModel;
  String? signaturToFile;

  @override
  void onInit() {
    super.onInit();
    agreementListCall();
  }

  // Agreement listing call
  Future<void> agreementListCall() async {
    try {
      update();
      final response = await _apiHelper.postApi(
        Constants.proAgreementListUrl,
        {},
      );
      ApiResponse.getResponse(response);
      proAgreementListModel = ProAgreementListModel.fromJson(response.body);
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Agreement detail call
  Future<void> agreementDetailCall({String? id}) async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(
        Constants.proAgreementDetailUrl,
        {"id": id},
      );
      ApiResponse.getResponse(response);
      proAgreementDetail = ProAgreementDetailModel.fromJson(response.body);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.PRO_AGREEMENT);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Rejected & Accepted Agreement Call
  Future<void> acceptedAgreementCall({String? id, String? status}) async {
    FormData formData = FormData({
      "provider_signature": MultipartFile(
        signaturToFile,
        filename: signaturToFile!.split('/').last,
      ),
      "id": id,
      "status": status,
    });
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(
        Constants.proAcceptAgreementUrl,
        formData,
      );
      ApiResponse.getResponse(response);
      signaturToFile = null;
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      if (Get.key.currentState?.canPop() ?? false) {
        Get.back();
      }
      CustomLoaders.closeDialog();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  Future<File?> getSignatureFile() async {
    final image = await signaturePadKey.currentState?.toImage();
    final byteData = await image?.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) return null;
    final pngBytes = byteData.buffer.asUint8List();
    final directory = await getTemporaryDirectory();
    final filePath = '${directory.path}/signature.png';
    File imgFile = File(filePath);
    await imgFile.writeAsBytes(pngBytes);
    signaturToFile = imgFile.path;
    Get.back();
    return imgFile;
  }
}
