import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class TopUpController extends GetxController {
  final manualAmountController = TextEditingController();
  final cardNumberController = TextEditingController();
  final cardholderNameController = TextEditingController();
  final expiryDateController = TextEditingController();
  final cvvController = TextEditingController();
  final RxList<VotePackageModel> votePackages = <VotePackageModel>[
    const VotePackageModel(
      votes: '10 Votes',
      price: '\$1.00',
      color: AppColors.amaranth,
    ),
    const VotePackageModel(
      votes: '50 Votes',
      price: '\$5.00',
      color: AppColors.grey929292,
    ),
    const VotePackageModel(
      votes: '100 Votes',
      price: '\$10.00',
      color: AppColors.yellowD28D0E,
    ),
  ].obs;
  final ApiHelper _apiHelper = ApiHelper.to;

  final RxInt selectedVotePackageIndex = 0.obs;
  final RxInt selectedPaymentCardIndex = 0.obs;
  final RxString manualAmount = ''.obs;

  @override
  void onInit() {
    super.onInit();
    manualAmountController.addListener(_syncManualAmount);
  }

  void _syncManualAmount() {
    manualAmount.value = manualAmountController.text.trim();
  }

  void selectVotePackage(int index) {
    if (index < 0 || index >= votePackages.length) return;
    selectedVotePackageIndex.value = index;
  }

  VotePackageModel? get selectedVotePackage => votePackages.isEmpty
      ? null
      : votePackages[selectedVotePackageIndex.value];

  double get checkoutTopUpAmount {
    final amount = _amountFromRouteArguments();
    if (amount > 0) return amount;
    return selectedTopUpAmount;
  }

  double get selectedTopUpAmount {
    final manualValue = double.tryParse(manualAmount.value);
    if (manualValue != null && manualValue > 0) return manualValue;

    final package = selectedVotePackage;
    if (package == null) return 0;

    return double.tryParse(package.price.replaceAll(RegExp(r'[^0-9.]'), '')) ??
        0;
  }

  String get payButtonTitle =>
      'Pay \$${checkoutTopUpAmount.toStringAsFixed(2)}';

  String get successfulVoteMessage {
    final package = selectedVotePackage;
    if (package == null) return 'Votes have been added to your account.';

    return '${package.votes.toLowerCase()} have been added to your account.';
  }

  void goToPaymentMethod() {
    FocusManager.instance.primaryFocus?.unfocus();

    if (selectedTopUpAmount <= 0) {
      _showTopUpError('Please select or enter a valid amount.');
      return;
    }
    Get.toNamed(
      Routes.TOP_UP_PAYMENT,
      arguments: {'amount': selectedTopUpAmount},
    );
  }

  Future<void> purchaseTokens() async {
    final amount = checkoutTopUpAmount;
    if (amount <= 0) {
      _showTopUpError('Please select or enter a valid amount.');
      return;
    }

    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.purchaseTokenUrl, {
        'amount': amount.toStringAsFixed(2),
      });
      final data = ApiResponse.getResponse(response) ?? response.body;
      final paymentIntent = _paymentIntentFromResponse(
        data ?? response.bodyString,
      );

      if (!paymentIntent.hasPaymentDetails) {
        _showTopUpError(
          'Payment intent created, but payment details not found.',
        );
        return;
      }

      CustomLoaders.closeDialog();
      await _presentStripePaymentSheet(paymentIntent.clientSecret);
      CustomLoaders.showLoading();

      await _confirmTokenPurchase(paymentIntent.transactionId);
      Get.offAllNamed(Routes.DASHBOARD);
      Get.snackbar(
        'Success',
        successfulVoteMessage,
        colorText: AppColors.white,
      );
    } on StripeException catch (e) {
      if (e.error.code != FailureCode.Canceled) {
        Get.snackbar(
          'Error',
          e.error.localizedMessage ??
              e.error.message ??
              'Payment was not completed.',
          colorText: AppColors.white,
        );
      }
    } on ApiError catch (e) {
      Get.snackbar('Error', e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar('Error', e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  double _amountFromRouteArguments() {
    final arguments = Get.arguments;
    if (arguments is! Map) return 0;

    final amount = arguments['amount'];
    if (amount is num) return amount.toDouble();
    return double.tryParse(amount?.toString() ?? '') ?? 0;
  }

  Future<void> _presentStripePaymentSheet(String clientSecret) async {
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: clientSecret,
        merchantDisplayName: AppStrings.appName,
        style: ThemeMode.dark,
      ),
    );
    await Stripe.instance.presentPaymentSheet();
  }

  Future<void> _confirmTokenPurchase(String transactionId) async {
    final response = await _apiHelper.postApi(
      Constants.confirmTokenPurchaseUrl,
      {'transaction_id': transactionId},
    );
    ApiResponse.getResponse(response);
  }

  _TokenPurchaseIntent _paymentIntentFromResponse(dynamic responseBody) {
    if (responseBody is String) {
      try {
        return _paymentIntentFromResponse(jsonDecode(responseBody));
      } on FormatException {
        return const _TokenPurchaseIntent();
      }
    }

    if (responseBody is! Map) return const _TokenPurchaseIntent();

    final directValue = _paymentIntentFromMap(responseBody);
    if (directValue.hasPaymentDetails) return directValue;

    final data = responseBody['data'];
    if (data is Map) return _paymentIntentFromMap(data);

    return const _TokenPurchaseIntent();
  }

  _TokenPurchaseIntent _paymentIntentFromMap(Map responseBody) {
    return _TokenPurchaseIntent(
      transactionId:
          responseBody['transaction_id']?.toString() ??
          responseBody['transactionId']?.toString() ??
          '',
      paymentIntentId:
          responseBody['payment_intent_id']?.toString() ??
          responseBody['payment_intent']?.toString() ??
          '',
      clientSecret:
          responseBody['client_secret']?.toString() ??
          responseBody['payment_intent_client_secret']?.toString() ??
          '',
    );
  }

  void _showTopUpError(String message) {
    Get.snackbar('Error', message, colorText: AppColors.white);
  }

  @override
  void onClose() {
    manualAmountController.removeListener(_syncManualAmount);
    manualAmountController.dispose();
    cardNumberController.dispose();
    cardholderNameController.dispose();
    expiryDateController.dispose();
    cvvController.dispose();
    super.onClose();
  }
}

class _TokenPurchaseIntent {
  final String transactionId;
  final String paymentIntentId;
  final String clientSecret;

  const _TokenPurchaseIntent({
    this.transactionId = '',
    this.paymentIntentId = '',
    this.clientSecret = '',
  });

  bool get hasPaymentDetails =>
      transactionId.isNotEmpty &&
      paymentIntentId.isNotEmpty &&
      clientSecret.isNotEmpty;
}

class VotePackageModel {
  final String votes;
  final String price;
  final Color color;

  const VotePackageModel({
    required this.votes,
    required this.price,
    required this.color,
  });
}
