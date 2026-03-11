import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';

class ProAgreementController extends GetxController {
  final selectedIndex = 0.obs;
  bool acceptTerms = false;
  bool paymentTerms = false;
  bool legalBinding = false;
  final GlobalKey<SfSignaturePadState> signaturePadKey =
      GlobalKey<SfSignaturePadState>();

  // Tab bar
  void changeIndex(int index) {
    selectedIndex.value = index;
    update();
  }
//hello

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
}
