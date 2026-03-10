import 'package:flutter/cupertino.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';

class CustomerAgreementController extends GetxController {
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

