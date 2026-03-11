import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/pro_agreement_list_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';
import '../../../common/constants.dart';
import '../../widgets/custom_loader.dart';

class ProAgreementController extends GetxController {
  final ApiHelper _apiHelper = ApiHelper.to;
  final selectedIndex = 0.obs;
  bool acceptTerms = false;
  bool paymentTerms = false;
  bool legalBinding = false;
  final GlobalKey<SfSignaturePadState> signaturePadKey =
      GlobalKey<SfSignaturePadState>();
  ProAgreementListModel? proAgreementListModel;

  @override
  void onInit() {
    super.onInit();
    agreementListCall();
  }

  // Tab bar
  void changeIndex(int index) {
    selectedIndex.value = index;
    update();
  }

  // Update accetp terms
  void updateAcceptTerms() {
    acceptTerms = !acceptTerms;
    update();
  }

  // Update payement terms
  void updatePaymentTerms() {
    paymentTerms = !paymentTerms;
    update();
  }

  // Update legal binding
  void updateLegalBinding() {
    legalBinding = !legalBinding;
    update();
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
}
