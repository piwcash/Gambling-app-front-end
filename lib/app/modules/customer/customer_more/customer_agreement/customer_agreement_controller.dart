import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/customer_accept_bid_model.dart';
import 'package:capturepro/app/models/generate_agreement_model.dart' as agreement_model;
import 'package:capturepro/app/modules/customer/customer_more/customer_agreement/customer_agreement_screen%20/customer_agreement_contract_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';

import '../../../../routes/app_pages.dart';
import '../../../widgets/custom_loader.dart';

enum AgreementEntryFlow { menu, bidAction }

// PaymentMilestone class - Serializable
class PaymentMilestone {
  String description;
  String amount;

  PaymentMilestone({
    required this.description,
    required this.amount,
  });

  // Convert to JSON for API calls
  Map<String, dynamic> toJson() {
    return {
      'description': description,
      'amount': amount,
    };
  }

  // Convert from JSON
  factory PaymentMilestone.fromJson(Map<String, dynamic> json) {
    return PaymentMilestone(
      description: json['description'] ?? '',
      amount: json['amount'] ?? '0',
    );
  }
}

class CustomerAgreementController extends GetxController {
  CustomerAgreementController();

  // ============ Date Controllers ============
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();

  // ============ Milestone Form Controllers ============
  final TextEditingController milestoneDescriptionController =
  TextEditingController();
  final TextEditingController milestoneAmountController =
  TextEditingController();

  // ============ Agreement Properties ============
  String agreementAmount = '0';

  Rx<DateTime?> selectedStartDate = Rx<DateTime?>(null);
  Rx<DateTime?> selectedEndDate = Rx<DateTime?>(null);

  // ============ Milestone Management ============
  RxList<PaymentMilestone> paymentMilestones = <PaymentMilestone>[].obs;
  RxString milestoneValidationError = ''.obs;
  RxBool isAddingMilestone = false.obs;

  // ============ Checkbox Properties ============
  bool acceptTerms = false;
  bool paymentTerms = false;
  bool legalBinding = false;

  final GlobalKey<SfSignaturePadState> signaturePadKey =
  GlobalKey<SfSignaturePadState>();

  final ApiHelper _apiHelper = ApiHelper.to;

  // ============ API Response Models ============
  CustomerAcceptBidModel? customerAcceptBidModel;
  agreement_model.CustomerGenerateAgreementModel? customerGenerateAgreementModel;
  int? selectedProjectId;
  int? selectedBidId;
  int? selectedReceiverId;
  AcceptedBids? selectedAcceptedBid;

  @override
  void onClose() {
    startDateController.dispose();
    endDateController.dispose();
    milestoneDescriptionController.dispose();
    milestoneAmountController.dispose();
    super.onClose();
  }

  // ============ Checkbox Methods ============

  void updateAcceptTerms() {
    acceptTerms = !acceptTerms;
    update();
  }

  void updatePaymentTerms() {
    paymentTerms = !paymentTerms;
    update();
  }

  void updateLegalBinding() {
    legalBinding = !legalBinding;
    update();
  }

  // ============ Validation Methods ============

  /// Validate milestone form inputs
  bool _validateMilestoneForm() {
    milestoneValidationError.value = '';

    final description = milestoneDescriptionController.text.trim();
    final amountText = milestoneAmountController.text.trim();

    if (description.isEmpty) {
      milestoneValidationError.value = 'Please describe what this milestone covers';
      return false;
    }

    if (amountText.isEmpty) {
      milestoneValidationError.value = 'Please enter a payment amount';
      return false;
    }

    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      milestoneValidationError.value = 'Please enter a valid amount greater than 0';
      return false;
    }

    final remaining = double.tryParse(remainingAmount) ?? 0;
    if (amount > remaining) {
      milestoneValidationError.value =
      'Amount exceeds remaining balance of ${_formatCurrency(remaining.toString())}';
      return false;
    }

    return true;
  }

  // ============ Payment Milestone Methods ============

  /// Add a new milestone with validation
  void addPaymentMilestone() {
    if (!_validateMilestoneForm()) {
      return;
    }

    try {
      isAddingMilestone.value = true;

      final description = milestoneDescriptionController.text.trim();
      final amount = milestoneAmountController.text.trim();

      paymentMilestones.add(
        PaymentMilestone(
          description: description,
          amount: amount,
        ),
      );

      // Clear form
      _clearMilestoneForm();
      milestoneValidationError.value = '';
      isAddingMilestone.value = false;

      update();

      // Show success message
      Get.snackbar(
        'Success',
        'Milestone added successfully',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      isAddingMilestone.value = false;
      Get.snackbar('Error', 'Failed to add milestone: $e');
    }
  }

  /// Clear the milestone form
  void _clearMilestoneForm() {
    milestoneDescriptionController.clear();
    milestoneAmountController.clear();
  }

  /// Remove a milestone by index with confirmation
  void removeMilestone(int index) {
    if (index < 0 || index >= paymentMilestones.length) return;

    final milestone = paymentMilestones[index];

    Get.dialog(
      AlertDialog(
        title: const Text('Remove Milestone?'),
        content: Text(
          'Are you sure you want to remove this milestone?\n\n${milestone.description}',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              paymentMilestones.removeAt(index);
              update();
              Get.back();
              Get.snackbar(
                'Removed',
                'Milestone removed',
                snackPosition: SnackPosition.BOTTOM,
                duration: const Duration(seconds: 2),
              );
            },
            child: const Text('Remove', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  /// Update milestone description
  void updateMilestoneDescription(int index, String description) {
    if (index >= 0 && index < paymentMilestones.length) {
      paymentMilestones[index].description = description;
      update();
    }
  }

  /// Update milestone amount
  void updateMilestoneAmount(int index, String amount) {
    if (index >= 0 && index < paymentMilestones.length) {
      paymentMilestones[index].amount = amount;
      update();
    }
  }

  /// Get milestone number for display
  String getMilestoneNumber(int index) {
    return 'Milestone ${index + 1}';
  }

  /// Calculate total milestone amount
  String get totalMilestoneAmount {
    double total = 0;
    for (var milestone in paymentMilestones) {
      total += double.tryParse(milestone.amount) ?? 0;
    }
    return total.toStringAsFixed(2);
  }

  /// Calculate remaining amount
  String get remainingAmount {
    double total = double.tryParse(agreementAmount) ?? 0;
    double spent = double.tryParse(totalMilestoneAmount) ?? 0;
    double remaining = total - spent;
    return remaining.toStringAsFixed(2);
  }

  /// Format currency value
  String _formatCurrency(String amount) {
    if (amount.isEmpty) return '\$0.00';
    final value = double.tryParse(amount) ?? 0;
    return '\$${value.toStringAsFixed(2)}';
  }

  // ============ Customer Accept Bid Call ============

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
        "receiver_id": receiverId,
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
    if (bidId == null) return null;

    for (final acceptedBid
    in customerAcceptBidModel?.data?.acceptedBids ?? <AcceptedBids>[]) {
      if (acceptedBid.id == bidId) {
        return acceptedBid;
      }
    }
    return null;
  }

  // ============ Agreement Generation Methods ============

  /// Customer Generate Agreement Call
  Future<void> customerGenerateAgreementCall({
    required int projectId,
    int? bidId,
    int? receiverId,
  }) async {
    CustomLoaders.showLoading();
    update();
    try {
      final body = <String, dynamic>{
        "project_id": projectId,
        "milestones": paymentMilestones.map((m) => m.toJson()).toList(),
        if (bidId != null) "bid_id": bidId,
        if (receiverId != null) "receiver_id": receiverId,
      };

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

  // ============ Agreement Getters ============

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

  String get agreementsAmount =>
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
      activeGeneratedAgreement?.providerEmail ??
          selectedAcceptedBid?.user?.email ??
          "";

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