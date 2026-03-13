import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/customer_accept_bid_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';

import '../../../widgets/custom_loader.dart';
import 'customer_agreement_view.dart';

class CustomerAgreementController extends GetxController {
  final selectedIndex = 0.obs;
  bool acceptTerms = false;
  bool paymentTerms = false;
  bool legalBinding = false;
  final GlobalKey<SfSignaturePadState> signaturePadKey =
      GlobalKey<SfSignaturePadState>();

  final ApiHelper _apiHelper = ApiHelper.to;

  CustomerAcceptBidModel? customerAcceptBidModel;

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

  // Customer Accept Bid Call
  Future<void> customerAcceptBidCall() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.acceptBidUrl, {});
      ApiResponse.getResponse(response);
      customerAcceptBidModel = CustomerAcceptBidModel.fromJson(response.body);
      CustomLoaders.closeDialog();
      Get.to(() => CustomerAgreementView());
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
}
