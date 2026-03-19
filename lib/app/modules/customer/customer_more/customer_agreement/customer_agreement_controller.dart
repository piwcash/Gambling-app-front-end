import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/customer_accept_bid_model.dart';
import 'package:capturepro/app/models/generate_agreement_model.dart' as agreement_model;
import 'package:capturepro/app/models/customer_agreement_detail_model.dart';
import 'package:capturepro/app/modules/customer/customer_more/customer_agreement/customer_agreement_screen%20/customer_agreement_contract_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';
import 'dart:typed_data';
import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'dart:ui' as ui;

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

  // Convert to JSON for API calls with correct key names
  Map<String, dynamic> toJson() {
    return {
      'milestone_description': description,
      'amount': amount,
    };
  }

  // Convert from JSON
  factory PaymentMilestone.fromJson(Map<String, dynamic> json) {
    return PaymentMilestone(
      description: json['milestone_description'] ?? json['description'] ?? '',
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

  // ============ Terms Controller ============
  final TextEditingController termsController = TextEditingController();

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

  // ============ Signature Properties ============
  final GlobalKey<SfSignaturePadState> signaturePadKey =
  GlobalKey<SfSignaturePadState>();
  String? customerSignatureBase64;
  String? signatureToFile;
  RxBool isSubmittingAgreement = false.obs;

  final ApiHelper _apiHelper = ApiHelper.to;

  // ============ API Response Models ============
  CustomerAcceptBidModel? customerAcceptBidModel;
  agreement_model.CustomerGenerateAgreementModel? customerGenerateAgreementModel;
  CustomerAgreementDetailModel? customerAgreementDetail;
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
    termsController.dispose();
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

  // ============ Agreement Detail Methods ============

  /// Fetch agreement detail and navigate to detail view
  Future<void> customerAgreementDetailCall({String? id}) async {
    CustomLoaders.showLoading();
    update();
    try {
      debugPrint('📥 Fetching agreement detail for ID: $id');
      final response = await _apiHelper.postApi(
        Constants.customerAgreementDetailUrl,
        {"id": id},
      );
      ApiResponse.getResponse(response);
      customerAgreementDetail =
          CustomerAgreementDetailModel.fromJson(response.body);
      debugPrint('✅ Agreement detail fetched successfully');
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.CUSTOMER_AGREEMENT_DETAIL_VIEW);
    } on ApiError catch (e) {
      debugPrint('❌ ApiError in customerAgreementDetailCall: ${e.message}');
      Get.snackbar("Error", e.message);
    } catch (e) {
      debugPrint('❌ Exception in customerAgreementDetailCall: $e');
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // ============ Agreement Initialization Methods ============

  /// Initialize agreement from accepted bid
  void initializeFromAcceptedBid(AcceptedBids? bid) {
    if (bid == null) {
      debugPrint('⚠️ Warning: initializeFromAcceptedBid called with null bid');
      return;
    }

    debugPrint('🔧 Initializing agreement from accepted bid: ${bid.id}');
    selectedAcceptedBid = bid;

    // Set agreement amount from bid
    agreementAmount = bid.bidAmount?.toString() ?? '0';
    debugPrint('💰 Agreement amount set to: $agreementAmount');

    // Set start date from project date
    if (bid.project?.date != null && bid.project!.date!.isNotEmpty) {
      startDateController.text = bid.project!.date!;
      debugPrint('📅 Start date set to: ${bid.project!.date}');
    }

    // Set end date from project endDate
    if (bid.project?.endDate != null && bid.project!.endDate!.isNotEmpty) {
      endDateController.text = bid.project!.endDate!;
      debugPrint('📅 End date set to: ${bid.project!.endDate}');
    }

    // Clear milestones for fresh start
    paymentMilestones.clear();
    debugPrint('🧹 Milestones cleared for fresh start');

    update();
  }

  /// Get agreement summary for signature sheet
  Map<String, String> getAgreementSummary() {
    return {
      'title': selectedAcceptedBid?.project?.title ?? 'Service Agreement',
      'category': selectedAcceptedBid?.project?.category ?? '',
      'description': selectedAcceptedBid?.description ??
          selectedAcceptedBid?.project?.description ??
          '',
      'providerName': selectedAcceptedBid?.user?.fullName ?? 'Professional',
      'totalAmount': _formatCurrency(agreementAmount),
      'startDate': startDateController.text,
      'endDate': endDateController.text,
      'milestonesCount': paymentMilestones.length.toString(),
    };
  }

  // ============ Validation Methods ============

  /// Validate milestone form inputs
  bool _validateMilestoneForm() {
    milestoneValidationError.value = '';

    final description = milestoneDescriptionController.text.trim();
    final amountText = milestoneAmountController.text.trim();

    if (description.isEmpty) {
      milestoneValidationError.value =
      'Please describe what this milestone covers';
      debugPrint('❌ Validation failed: Empty milestone description');
      return false;
    }

    if (amountText.isEmpty) {
      milestoneValidationError.value = 'Please enter a payment amount';
      debugPrint('❌ Validation failed: Empty milestone amount');
      return false;
    }

    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      milestoneValidationError.value =
      'Please enter a valid amount greater than 0';
      debugPrint('❌ Validation failed: Invalid amount - $amountText');
      return false;
    }

    final remaining = double.tryParse(remainingAmount) ?? 0;
    if (amount > remaining) {
      milestoneValidationError.value =
      'Amount exceeds remaining balance of ${_formatCurrency(remaining.toString())}';
      debugPrint(
          '❌ Validation failed: Amount $amount exceeds remaining $remaining');
      return false;
    }

    debugPrint('✅ Milestone validation passed');
    return true;
  }

  /// Validate agreement form before submission
  bool _validateAgreementForm() {
    if (startDateController.text.isEmpty) {
      debugPrint('❌ Validation failed: Start date is empty');
      Get.snackbar('Error', 'Please select a start date');
      return false;
    }

    if (endDateController.text.isEmpty) {
      debugPrint('❌ Validation failed: End date is empty');
      Get.snackbar('Error', 'Please select an end date');
      return false;
    }

    if (paymentMilestones.isEmpty) {
      debugPrint('❌ Validation failed: No payment milestones added');
      Get.snackbar('Error', 'Please add at least one payment milestone');
      return false;
    }

    if (!acceptTerms || !paymentTerms || !legalBinding) {
      debugPrint(
          '❌ Validation failed: Not all terms accepted - acceptTerms: $acceptTerms, paymentTerms: $paymentTerms, legalBinding: $legalBinding');
      Get.snackbar('Error', 'Please accept all terms and conditions');
      return false;
    }

    if (signatureToFile == null || signatureToFile!.isEmpty) {
      debugPrint('❌ Validation failed: No signature provided');
      Get.snackbar('Error', 'Please provide your signature');
      return false;
    }

    debugPrint('✅ Agreement form validation passed');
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

      debugPrint(
          '➕ Adding milestone: $description - Amount: $amount');

      paymentMilestones.add(
        PaymentMilestone(
          description: description,
          amount: amount,
        ),
      );

      debugPrint(
          '✅ Milestone added. Total milestones: ${paymentMilestones.length}');
      debugPrint('💰 Total milestone amount: $totalMilestoneAmount');
      debugPrint('💵 Remaining amount: $remainingAmount');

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
      debugPrint('❌ Error adding milestone: $e');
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
    if (index < 0 || index >= paymentMilestones.length) {
      debugPrint(
          '⚠️ Warning: Invalid milestone index - $index (total: ${paymentMilestones.length})');
      return;
    }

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
              debugPrint('🗑️ Milestone removed at index: $index');
              debugPrint(
                  '📊 Updated total: ${paymentMilestones.length} milestones');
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
      debugPrint('✏️ Updated milestone $index description to: $description');
      update();
    }
  }

  /// Update milestone amount
  void updateMilestoneAmount(int index, String amount) {
    if (index >= 0 && index < paymentMilestones.length) {
      paymentMilestones[index].amount = amount;
      debugPrint(
          '✏️ Updated milestone $index amount to: $amount');
      debugPrint('💰 New total milestone amount: $totalMilestoneAmount');
      debugPrint('💵 New remaining amount: $remainingAmount');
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

  // ============ Signature Methods ============

  /// Capture signature from signature pad and save as file
  Future<File?> getSignatureFile() async {
    try {
      debugPrint('📸 Capturing signature from signature pad...');
      final image = await signaturePadKey.currentState?.toImage();
      final byteData = await image?.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) {
        debugPrint('❌ Failed to capture signature: byteData is null');
        Get.snackbar('Error', 'Failed to capture signature');
        return null;
      }

      final pngBytes = byteData.buffer.asUint8List();
      final directory = await getTemporaryDirectory();
      final filePath = '${directory.path}/signature.png';
      File imgFile = File(filePath);
      await imgFile.writeAsBytes(pngBytes);
      signatureToFile = imgFile.path;
      debugPrint('✅ Signature saved to: $filePath (${pngBytes.length} bytes)');
      Get.back();
      return imgFile;
    } catch (e) {
      debugPrint('❌ Error capturing signature: $e');
      Get.snackbar('Error', 'Failed to capture signature: $e');
      return null;
    }
  }

  /// Clear signature pad
  void clearSignature() {
    signaturePadKey.currentState?.clear();
    signatureToFile = null;
    debugPrint('🧹 Signature cleared');
    update();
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
      debugPrint(
          '📤 Sending accept bid request - projectId: $projectId, bidId: $bidId, receiverId: $receiverId');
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

      debugPrint('✅ Bid accepted successfully');
      debugPrint(
          '📊 Selected bid: ${selectedAcceptedBid?.id}, Amount: ${selectedAcceptedBid?.bidAmount}');

      // Initialize form with accepted bid data
      initializeFromAcceptedBid(selectedAcceptedBid);
      _hydrateContractFields();

      CustomLoaders.closeDialog();
      _navigateAfterAcceptBid(flow);

      update();
    } on ApiError catch (e) {
      debugPrint('❌ ApiError in customerAcceptBidCall: ${e.message}');
      Get.snackbar("Error", e.message);
    } catch (e) {
      debugPrint('❌ Exception in customerAcceptBidCall: $e');
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  void _navigateAfterAcceptBid(AgreementEntryFlow flow) {
    if (flow == AgreementEntryFlow.menu) {
      debugPrint('🔀 Navigating to menu flow');
      Get.toNamed(Routes.CUSTOMER_AGREEMENT);
      return;
    }

    debugPrint('🔀 Navigating to bid action flow');
    Get.to(() => const CustomerAgreementContractView());
  }

  AcceptedBids? _findSelectedAcceptedBid(int? bidId) {
    if (bidId == null) {
      debugPrint('⚠️ Warning: _findSelectedAcceptedBid called with null bidId');
      return null;
    }

    for (final acceptedBid
    in customerAcceptBidModel?.data?.acceptedBids ?? <AcceptedBids>[]) {
      if (acceptedBid.id == bidId) {
        debugPrint('🔍 Found accepted bid: ${acceptedBid.id}');
        return acceptedBid;
      }
    }
    debugPrint('⚠️ Warning: Accepted bid not found for bidId: $bidId');
    return null;
  }

  // ============ Agreement Generation Methods ============

  /// Customer Generate Agreement Call with signature file
  /// Sends data in the format expected by the API:
  /// {
  ///   "project_id": 1,
  ///   "bid_id": 1,
  ///   "receiver_id": 18,
  ///   "start_date": "2026-02-28",
  ///   "end_date": "2026-03-28",
  ///   "terms_conditions": "this is agreement",
  ///   "total_amount": 1000,
  ///   "customer_signature": (file),
  ///   "milestones": [{"milestone_description": "...", "amount": "..."}, ...]
  /// }
  Future<void> customerGenerateAgreementCall({
    required int projectId,
    int? bidId,
    int? receiverId,
  }) async {
    CustomLoaders.showLoading();
    update();
    try {
      debugPrint('═════════════════════════════════════════');
      debugPrint('📤 GENERATING AGREEMENT');
      debugPrint('═════════════════════════════════════════');
      debugPrint('📊 Request Parameters:');
      debugPrint('  - Project ID: $projectId');
      debugPrint('  - Bid ID: $bidId');
      debugPrint('  - Receiver ID: $receiverId');
      debugPrint('  - Start Date: ${startDateController.text}');
      debugPrint('  - End Date: ${endDateController.text}');
      debugPrint('  - Total Amount: $agreementAmount');
      debugPrint('  - Terms: ${termsController.text.isEmpty ? 'None' : 'Provided'}');
      debugPrint('  - Signature File: ${signatureToFile ?? 'Not provided'}');
      debugPrint('  - Number of Milestones: ${paymentMilestones.length}');

      // Create FormData
      FormData formData = FormData({
        "project_id": projectId.toString(),
        "start_date": startDateController.text,
        "end_date": endDateController.text,
        "total_amount": agreementAmount,
        if (termsController.text.isNotEmpty)
          "terms_conditions": termsController.text,
        if (bidId != null) "bid_id": bidId.toString(),
        if (receiverId != null) "receiver_id": receiverId.toString(),
        if (signatureToFile != null)
          "customer_signature": MultipartFile(
            signatureToFile,
            filename: signatureToFile!.split('/').last,
          ),
      });

      // Add milestones as array notation
      for (int i = 0; i < paymentMilestones.length; i++) {
        formData.fields.addAll([
          MapEntry(
            'milestones[$i][milestone_description]',
            paymentMilestones[i].description,
          ),
          MapEntry(
            'milestones[$i][amount]',
            paymentMilestones[i].amount,
          ),
        ]);
      }

      // ✅ LOG WHAT WE'RE SENDING
      debugPrint('');
      debugPrint('📋 FORM DATA BEING SENT:');
      debugPrint('═════════════════════════════════════════');
      for (var field in formData.fields) {
        debugPrint('${field.key}: ${field.value}');
      }
      debugPrint('═════════════════════════════════════════');
      debugPrint('');

      final response = await _apiHelper.postApi(
        Constants.generateAgreementUrl,
        formData,
      );

      ApiResponse.getResponse(response);

      // ✅ LOG WHAT WE RECEIVED
      debugPrint('');
      debugPrint('📥 API RESPONSE RECEIVED:');
      debugPrint('═════════════════════════════════════════');
      debugPrint(jsonEncode(response.body));
      debugPrint('═════════════════════════════════════════');
      debugPrint('');

      customerGenerateAgreementModel =
          agreement_model.CustomerGenerateAgreementModel.fromJson(
            response.body,
          );
      _hydrateContractFields();

      debugPrint('✅ Agreement generated successfully');
      debugPrint(
          '📄 Agreement ID: ${customerGenerateAgreementModel?.data?.agreementId}');
      debugPrint('═════════════════════════════════════════');

      CustomLoaders.closeDialog();
      Get.toNamed(Routes.CUSTOMER_AGREEMENT_DETAIL_VIEW);
      update();
    } on ApiError catch (e) {
      debugPrint('❌ ApiError in customerGenerateAgreementCall:');
      debugPrint('   Message: ${e.message}');
      debugPrint('═════════════════════════════════════════');
      Get.snackbar("Error", e.message);
      CustomLoaders.closeDialog();
    } catch (e) {
      debugPrint('❌ Exception in customerGenerateAgreementCall:');
      debugPrint('   Error: $e');
      debugPrint('   Type: ${e.runtimeType}');
      debugPrint('═════════════════════════════════════════');
      Get.snackbar("Error", e.toString());
      CustomLoaders.closeDialog();
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  /// Submit agreement with signature from digital signature sheet
  Future<void> submitAgreementWithSignature() async {
    debugPrint('🔐 Submitting agreement with signature');
    if (!_validateAgreementForm()) {
      debugPrint('❌ Agreement form validation failed');
      return;
    }

    if (selectedProjectId == null) {
      debugPrint('❌ Project ID is missing');
      Get.snackbar("Error", "Project id is missing.");
      return;
    }

    try {
      isSubmittingAgreement.value = true;

      await customerGenerateAgreementCall(
        projectId: selectedProjectId!,
        bidId: selectedBidId,
        receiverId: selectedReceiverId,
      );
    } catch (e) {
      debugPrint('❌ Error submitting agreement: $e');
    } finally {
      isSubmittingAgreement.value = false;
    }
  }

  /// Generate agreement for a selected bid
  Future<void> generateAgreementForSelectedBid() async {
    debugPrint('📝 Generating agreement for selected bid');
    if (selectedProjectId == null) {
      debugPrint('❌ Project ID is missing');
      Get.snackbar("Error", "Project id is missing.");
      return;
    }
    if (selectedBidId == null) {
      debugPrint('❌ Bid ID is missing');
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
          customerAgreementDetail?.data?.title ??
          "Service Agreement";

  String get agreementCategory =>
      activeGeneratedAgreement?.category ??
          selectedAcceptedBid?.project?.category ??
          customerAgreementDetail?.data?.category ??
          "";

  String get agreementSubcategory =>
      activeGeneratedAgreement?.subcategory ??
          selectedAcceptedBid?.project?.subcategory ??
          customerAgreementDetail?.data?.subcategory ??
          "";

  String get agreementDescription =>
      activeGeneratedAgreement?.description ??
          selectedAcceptedBid?.description ??
          selectedAcceptedBid?.project?.description ??
          customerAgreementDetail?.data?.description ??
          "";

  String get agreementLocation =>
      activeGeneratedAgreement?.location ??
          selectedAcceptedBid?.project?.location ??
          customerAgreementDetail?.data?.location ??
          "";

  String get agreementsAmount =>
      activeGeneratedAgreement?.totalAmount ??
          selectedAcceptedBid?.bidAmount?.toString() ??
          customerAgreementDetail?.data?.totalAmount ??
          "";

  String get agreementCustomerName =>
      activeGeneratedAgreement?.customerName ??
          customerAgreementDetail?.data?.customerName ??
          "Customer";

  String get agreementCustomerEmail =>
      activeGeneratedAgreement?.customerEmail ??
          customerAgreementDetail?.data?.customerEmail ??
          "";

  String get agreementCustomerLocation =>
      activeGeneratedAgreement?.customerLocation ??
          customerAgreementDetail?.data?.customerLocation ??
          agreementLocation;

  String get agreementProviderName =>
      activeGeneratedAgreement?.providerName ??
          selectedAcceptedBid?.user?.fullName ??
          customerAgreementDetail?.data?.providerName ??
          "Professional";

  String get agreementProviderEmail =>
      activeGeneratedAgreement?.providerEmail ??
          selectedAcceptedBid?.user?.email ??
          customerAgreementDetail?.data?.providerEmail ??
          "";

  String get agreementIdLabel =>
      activeGeneratedAgreement?.agreementId?.isNotEmpty == true
          ? activeGeneratedAgreement!.agreementId!
          : customerAgreementDetail?.data?.agreementId?.isNotEmpty == true
          ? customerAgreementDetail!.data!.agreementId!
          : "Pending";

  String get agreementCreatedAt =>
      activeGeneratedAgreement?.createdAt ??
          selectedAcceptedBid?.createdAt ??
          customerAgreementDetail?.data?.createdAt ??
          "";

  String get agreementStartDate =>
      activeGeneratedAgreement?.startDate ??
          selectedAcceptedBid?.project?.date ??
          customerAgreementDetail?.data?.startDate ??
          "";

  String get agreementEndDate =>
      activeGeneratedAgreement?.endDate ??
          selectedAcceptedBid?.project?.endDate ??
          customerAgreementDetail?.data?.endDate ??
          "";

  String get agreementTerms =>
      activeGeneratedAgreement?.termsConditions?.isNotEmpty == true
          ? activeGeneratedAgreement!.termsConditions!
          : customerAgreementDetail?.data?.termsConditions?.isNotEmpty == true
          ? customerAgreementDetail!.data!.termsConditions!
          : "No additional terms added.";

  String get signatureStatusText {
    final status = activeGeneratedAgreement?.requestStatus ??
        customerAgreementDetail?.data?.requestStatus;
    return status == 1 ? "Signed" : "Pending signature";
  }

  /// Hydrate contract fields from available data sources
  void _hydrateContractFields() {
    final startDate = agreementStartDate;
    final endDate = agreementEndDate;

    if (startDateController.text.isEmpty || activeGeneratedAgreement != null) {
      startDateController.text = startDate;
      debugPrint('🔄 Hydrated start date: $startDate');
    }
    if (endDateController.text.isEmpty || activeGeneratedAgreement != null) {
      endDateController.text = endDate;
      debugPrint('🔄 Hydrated end date: $endDate');
    }
  }
}