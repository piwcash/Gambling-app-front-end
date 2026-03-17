import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/customer_accept_bid_model.dart';
import 'package:capturepro/app/models/generate_agreement_model.dart' as agreement_model;
import 'package:capturepro/app/modules/customer/customer_more/customer_agreement/customer_agreement_screen%20/customer_agreement_contract_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';

import '../../../../routes/app_pages.dart';
import '../../../widgets/custom_loader.dart';

enum AgreementEntryFlow { menu, bidAction }

class CustomerAgreementController extends GetxController {
  CustomerAgreementController();

  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();

  Rx<DateTime?> selectedStartDate = Rx<DateTime?>(null);
  Rx<DateTime?> selectedEndDate = Rx<DateTime?>(null);

  bool acceptTerms = false;
  bool paymentTerms = false;
  bool legalBinding = false;

  final GlobalKey<SfSignaturePadState> signaturePadKey =
      GlobalKey<SfSignaturePadState>();

  final ApiHelper _apiHelper = ApiHelper.to;

  CustomerAcceptBidModel? customerAcceptBidModel;
  agreement_model.CustomerGenerateAgreementModel? customerGenerateAgreementModel;
  int? selectedProjectId;
  int? selectedBidId;
  int? selectedReceiverId;
  AcceptedBids? selectedAcceptedBid;

  // Tab bar


  // Update accept terms
  void updateAcceptTerms() {
    acceptTerms = !acceptTerms;
    update();
  }

  // Update payment terms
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
  Future<void> customerAcceptBidCall({
    required AgreementEntryFlow flow,
    int? projectId,
    int? bidId,
    int? receiverId,
  }) async {
    CustomLoaders.showLoading();
    update();

    try {
      final body = <String, dynamic>{
        "project_id": projectId,
        "bid_id": bidId,
        "receiver_id": receiverId, // keep only if backend requires it
      };

      final response = await _apiHelper.postApi(Constants.acceptBidUrl, body);
      ApiResponse.getResponse(response);

      customerAcceptBidModel = CustomerAcceptBidModel.fromJson(response.body);
      customerGenerateAgreementModel = null;
      selectedProjectId = projectId;
      selectedBidId = bidId;
      selectedReceiverId = receiverId;
      selectedAcceptedBid = _findSelectedAcceptedBid(bidId);
      _hydrateContractFields();

      CustomLoaders.closeDialog();
      _navigateAfterAcceptBid(flow);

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

  void _navigateAfterAcceptBid(AgreementEntryFlow flow) {
    if (flow == AgreementEntryFlow.menu) {
      Get.toNamed(Routes.CUSTOMER_AGREEMENT);
      return;
    }

    Get.to(() => const CustomerAgreementContractView());
  }

  AcceptedBids? _findSelectedAcceptedBid(int? bidId) {
    if (bidId == null) {
      return null;
    }

    for (final acceptedBid
        in customerAcceptBidModel?.data?.acceptedBids ?? <AcceptedBids>[]) {
      if (acceptedBid.id == bidId) {
        return acceptedBid;
      }
    }

    return null;
  }

  // Customer Generate Agreement Call
  Future<void> customerGenerateAgreementCall({
    required int projectId,
    int? bidId,
    int? receiverId,
  }) async {
    CustomLoaders.showLoading();
    update();
    try {
      final body = <String, dynamic>{"project_id": projectId};
      if (bidId != null) {
        body["bid_id"] = bidId;
      }

      final response = await _apiHelper.postApi(
        Constants.generateAgreementUrl,
        body,
      );

      ApiResponse.getResponse(response);

      customerGenerateAgreementModel =
          agreement_model.CustomerGenerateAgreementModel.fromJson(
        response.body,
      );
      _hydrateContractFields();

      CustomLoaders.closeDialog();
      Get.toNamed(Routes.CUSTOMER_AGREEMENT_DETAIL_VIEW);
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

  Future<void> generateAgreementForSelectedBid() async {
    if (selectedProjectId == null) {
      Get.snackbar("Error", "Project id is missing.");
      return;
    }
    if (selectedBidId == null) {
      Get.snackbar("Error", "Bid id is missing.");
      return;
    }

    await customerGenerateAgreementCall(
      projectId: selectedProjectId!,
      bidId: selectedBidId,
      receiverId: selectedReceiverId,
    );
  }

  agreement_model.Data? get activeGeneratedAgreement =>
      customerGenerateAgreementModel?.data;

  String get agreementTitle =>
      activeGeneratedAgreement?.title ??
      selectedAcceptedBid?.project?.title ??
      "Service Agreement";

  String get agreementCategory =>
      activeGeneratedAgreement?.category ??
      selectedAcceptedBid?.project?.category ??
      "";

  String get agreementSubcategory =>
      activeGeneratedAgreement?.subcategory ??
      selectedAcceptedBid?.project?.subcategory ??
      "";

  String get agreementDescription =>
      activeGeneratedAgreement?.description ??
      selectedAcceptedBid?.description ??
      selectedAcceptedBid?.project?.description ??
      "";

  String get agreementLocation =>
      activeGeneratedAgreement?.location ??
      selectedAcceptedBid?.project?.location ??
      "";

  String get agreementAmount =>
      activeGeneratedAgreement?.totalAmount ??
      selectedAcceptedBid?.bidAmount?.toString() ??
      "";

  String get agreementCustomerName =>
      activeGeneratedAgreement?.customerName ?? "Customer";

  String get agreementCustomerEmail =>
      activeGeneratedAgreement?.customerEmail ?? "";

  String get agreementCustomerLocation =>
      activeGeneratedAgreement?.customerLocation ?? agreementLocation;

  String get agreementProviderName =>
      activeGeneratedAgreement?.providerName ??
      selectedAcceptedBid?.user?.fullName ??
      "Professional";

  String get agreementProviderEmail =>
      activeGeneratedAgreement?.providerEmail ?? selectedAcceptedBid?.user?.email ?? "";

  String get agreementIdLabel =>
      activeGeneratedAgreement?.agreementId?.isNotEmpty == true
      ? activeGeneratedAgreement!.agreementId!
      : "Pending";

  String get agreementCreatedAt =>
      activeGeneratedAgreement?.createdAt ??
      selectedAcceptedBid?.createdAt ??
      "";

  String get agreementStartDate =>
      activeGeneratedAgreement?.startDate ??
      selectedAcceptedBid?.project?.date ??
      "";

  String get agreementEndDate =>
      activeGeneratedAgreement?.endDate ??
      selectedAcceptedBid?.project?.endDate ??
      "";

  String get agreementTerms =>
      activeGeneratedAgreement?.termsConditions?.isNotEmpty == true
      ? activeGeneratedAgreement!.termsConditions!
      : "No additional terms added.";

  String get signatureStatusText =>
      activeGeneratedAgreement?.requestStatus == 1
      ? "Signed"
      : "Pending signature";

  void _hydrateContractFields() {
    final startDate = agreementStartDate;
    final endDate = agreementEndDate;

    if (startDateController.text.isEmpty || activeGeneratedAgreement != null) {
      startDateController.text = startDate;
    }
    if (endDateController.text.isEmpty || activeGeneratedAgreement != null) {
      endDateController.text = endDate;
    }
  }
}
