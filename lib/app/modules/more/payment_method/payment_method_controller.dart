import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/card_listing_model.dart';
import 'package:sportbetting/app/routes/app_pages.dart';
import '../../../common_widget/custome_loader.dart';
import '../../../data/api_response.dart';

class PaymentMethodController extends GetxController {
  final manualAmountController = TextEditingController();
  final cardNumberController = TextEditingController();
  final cardholderNameController = TextEditingController();
  final expiryDateController = TextEditingController();
  final cvvController = TextEditingController();
  final RxInt selectedVotePackageIndex = 0.obs;
  final RxInt selectedPaymentCardIndex = 0.obs;
  final RxString manualAmount = ''.obs;
  final ApiHelper _apiHelper = ApiHelper.to;
  CardListingModel? cardListingModel;
  bool isGettingCards = false;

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

  final RxList<PaymentCardModel> cards = <PaymentCardModel>[
    // AppAssets.imagesMarterCard,
    const PaymentCardModel(
      brandAsset: AppAssets.imagesVisaCard,
      lastFourDigits: '',
      expiresAt: '',
    ),
  ].obs;

  void selectVotePackage(int index) {
    if (index < 0 || index >= votePackages.length) return;
    selectedVotePackageIndex.value = index;
  }

  void selectPaymentCard(int index) {
    if (index < 0 || index >= cards.length) return;
    selectedPaymentCardIndex.value = index;
  }

  VotePackageModel? get selectedVotePackage => votePackages.isEmpty
      ? null
      : votePackages[selectedVotePackageIndex.value];

  PaymentCardModel? get selectedPaymentCard =>
      cards.isEmpty || selectedPaymentCardIndex.value >= cards.length
      ? null
      : cards[selectedPaymentCardIndex.value];

  double get selectedTopUpAmount {
    final manualValue = double.tryParse(manualAmount.value);
    if (manualValue != null && manualValue > 0) return manualValue;

    final package = selectedVotePackage;
    if (package == null) return 0;

    return double.tryParse(package.price.replaceAll(RegExp(r'[^0-9.]'), '')) ??
        0;
  }

  String get payButtonTitle =>
      'Pay \$${selectedTopUpAmount.toStringAsFixed(2)}';

  String get successfulVoteMessage {
    final package = selectedVotePackage;
    if (package == null) return 'Votes have been added to your account.';

    return '${package.votes.toLowerCase()} have been added to your account.';
  }

  List<PaymentReceiptItemModel> get paymentReceiptItems {
    return [
      PaymentReceiptItemModel(
        title: 'Amount Paid',
        value: selectedVotePackage?.price ?? '\$0.00',
      ),
      const PaymentReceiptItemModel(
        title: 'Transaction ID',
        value: 'HGJH534534',
      ),
      const PaymentReceiptItemModel(
        title: 'Date & Time',
        value: 'May 11, 2026 | 10:30 AM',
      ),
    ];
  }

  @override
  void onInit() {
    super.onInit();
    manualAmountController.addListener(_syncManualAmount);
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

  void _syncManualAmount() {
    manualAmount.value = manualAmountController.text.trim();
  }

  // Purchase Token for Vote balance
  Future<void> purchaseTokens() async {
    FocusManager.instance.primaryFocus?.unfocus();

    final amount = selectedTopUpAmount;
    if (amount <= 0) {
      _showCardError('Please select or enter a valid amount.');
      return;
    }
    final selectedStripeCard = selectedPaymentCard;
    CustomLoaders.showLoading();
    update();
    try {
      final body = <String, dynamic>{'amount': amount.toStringAsFixed(2)};
      final stripePaymentMethodId = selectedStripeCard?.stripePaymentMethodId
          .trim();
      if (stripePaymentMethodId != null && stripePaymentMethodId.isNotEmpty) {
        body['stripe_payment_method_id'] = stripePaymentMethodId;
      }

      final response = await _apiHelper.postApi(
        Constants.purchaseTokenUrl,
        body,
      );
      final data = ApiResponse.getResponse(response) ?? response.body;
      final paymentIntent = _paymentIntentFromResponse(
        data ?? response.bodyString,
      );

      if (!paymentIntent.hasPaymentDetails) {
        _showCardError(
          'Payment intent created, but payment details not found.',
        );
        return;
      }

      CustomLoaders.closeDialog();
      await _presentStripePaymentSheet(paymentIntent, selectedStripeCard);
      CustomLoaders.showLoading();

      final receipt = await _confirmTokenPurchase(paymentIntent.transactionId);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.PAYMENT_SUCCESS, arguments: receipt);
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
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Add New Card
  Future<void> addCard() async {
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.addCardUrl, {});
      final data = ApiResponse.getResponse(response) ?? response.body;
      final setupIntent = _cardSetupIntentFromResponse(data);
      if (!setupIntent.hasRequiredDetails) {
        _showCardError('Unable to start card setup. Please try again.');
        return;
      }

      CustomLoaders.closeDialog();
      await _presentAddCardPaymentSheet(setupIntent);
      _clearCardFields();
      await getCards();
      Get.snackbar(
        'Success',
        'Card added successfully',
        colorText: AppColors.white,
      );
      update();
    } on StripeException catch (e) {
      if (e.error.code != FailureCode.Canceled) {
        Get.snackbar(
          'Error',
          e.error.localizedMessage ??
              e.error.message ??
              'Please check your internet connection',
          colorText: AppColors.white,
        );
      }
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Get Card Listing
  Future<void> getCards() async {
    if (isGettingCards) return;
    isGettingCards = true;
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.getApi(Constants.addCardUrl);
      final data = ApiResponse.getResponse(response) ?? response.body;
      cardListingModel = _cardListingFromResponse(data ?? response.body);
      cards.assignAll(_cardsFromCardListing(cardListingModel));
      _selectDefaultCard();
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isGettingCards = false;
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Delete Card
  Future<void> deleteCard(String? paymentMethodId) async {
    if (paymentMethodId == null || paymentMethodId.trim().isEmpty) {
      Get.snackbar("Error", "Card id not found.", colorText: AppColors.white);
      return;
    }
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.deleteApi(
        '${Constants.addCardUrl}/$paymentMethodId',
      );
      ApiResponse.getResponse(response);
      cardListingModel?.data?.removeWhere(
        (card) =>
            card.paymentMethodId == paymentMethodId ||
            card.stripePaymentMethodId == paymentMethodId,
      );
      cards.assignAll(_cardsFromCardListing(cardListingModel));
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // PAY WITH SAVE CARD
  Future<void> payWithSaveCard() async {
    FocusManager.instance.primaryFocus?.unfocus();

    final amount = selectedTopUpAmount;
    if (amount <= 0) {
      _showCardError('Please select or enter a valid amount.');
      return;
    }

    final paymentMethodId = selectedPaymentCard?.stripePaymentMethodId.trim();
    if (paymentMethodId == null || paymentMethodId.isEmpty) {
      _showCardError('Please select a saved card.');
      return;
    }

    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.postApi(Constants.payWithSaveCarUrl, {
        "amount": amount.toStringAsFixed(2),
        "payment_method_id": paymentMethodId,
      });
      final data = ApiResponse.getResponse(response) ?? response.body;
      final receipt = _receiptFromResponse(data ?? response.bodyString);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.PAYMENT_SUCCESS, arguments: receipt);
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  CardListingModel? _cardListingFromResponse(dynamic responseBody) {
    if (responseBody is Map<String, dynamic>) {
      return CardListingModel.fromJson(responseBody);
    }
    if (responseBody is Map) {
      return CardListingModel.fromJson(Map<String, dynamic>.from(responseBody));
    }
    return null;
  }

  List<PaymentCardModel> _cardsFromCardListing(CardListingModel? model) {
    final cardList = model?.data;
    if (cardList == null) return cards.toList();
    return cardList
        .map((card) {
          final brand = card.brand ?? '';
          final lastFour = card.lastFour ?? '';
          final expiryMonth = card.expiryMonth ?? '';
          final expiryYear = card.expiryYear ?? '';
          return PaymentCardModel(
            brandAsset: _brandAsset(brand),
            lastFourDigits: lastFour,
            expiresAt: _formatExpiry(expiryMonth, expiryYear),
            stripePaymentMethodId:
                card.paymentMethodId ?? card.stripePaymentMethodId ?? '',
            cardholderName: card.cardholderName ?? '',
            isDefault: card.isDefault ?? false,
          );
        })
        .where((card) => card.lastFourDigits.isNotEmpty)
        .toList();
  }

  void _selectDefaultCard() {
    if (cards.isEmpty) {
      selectedPaymentCardIndex.value = 0;
      return;
    }

    final defaultCardIndex = cards.indexWhere((card) => card.isDefault);
    if (defaultCardIndex != -1) {
      selectedPaymentCardIndex.value = defaultCardIndex;
      return;
    }

    if (selectedPaymentCardIndex.value >= cards.length) {
      selectedPaymentCardIndex.value = 0;
    }
  }

  String _brandAsset(String brand) {
    final normalizedBrand = brand.toLowerCase();
    if (normalizedBrand.contains('master')) return AppAssets.imagesMarterCard;
    return AppAssets.imagesVisaCard;
  }

  String _formatExpiry(String month, String year) {
    if (month.isEmpty && year.isEmpty) return '';
    final paddedMonth = month.padLeft(2, '0');
    final shortYear = year.length > 2 ? year.substring(year.length - 2) : year;
    return '$paddedMonth/$shortYear';
  }

  void _showCardError(String message) {
    Get.snackbar('Error', message, colorText: AppColors.white);
  }

  void _clearCardFields() {
    cardNumberController.clear();
    cardholderNameController.clear();
    expiryDateController.clear();
    cvvController.clear();
  }

  Future<void> _presentStripePaymentSheet(
    _TokenPurchaseIntent paymentIntent,
    PaymentCardModel? selectedStripeCard,
  ) async {
    final cardholderName = selectedStripeCard?.cardholderName.trim();
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: paymentIntent.clientSecret,
        customerId: paymentIntent.customerId.isEmpty
            ? null
            : paymentIntent.customerId,
        customerEphemeralKeySecret: paymentIntent.ephemeralKeySecret.isEmpty
            ? null
            : paymentIntent.ephemeralKeySecret,
        merchantDisplayName: AppStrings.appName,
        billingDetails: cardholderName == null || cardholderName.isEmpty
            ? null
            : BillingDetails(name: cardholderName),
        style: ThemeMode.dark,
      ),
    );
    FocusManager.instance.primaryFocus?.unfocus();
    await Stripe.instance.presentPaymentSheet();
  }

  Future<void> _presentAddCardPaymentSheet(_CardSetupIntent setupIntent) async {
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        setupIntentClientSecret: setupIntent.setupIntentClientSecret,
        customerId: setupIntent.customerId,
        customerEphemeralKeySecret: setupIntent.ephemeralKeySecret,
        merchantDisplayName: AppStrings.appName,
        style: ThemeMode.system,
      ),
    );
    FocusManager.instance.primaryFocus?.unfocus();
    await Stripe.instance.presentPaymentSheet();
  }

  _CardSetupIntent _cardSetupIntentFromResponse(dynamic responseBody) {
    if (responseBody is String) {
      try {
        return _cardSetupIntentFromResponse(jsonDecode(responseBody));
      } on FormatException {
        return const _CardSetupIntent();
      }
    }

    if (responseBody is! Map) return const _CardSetupIntent();

    final directValue = _cardSetupIntentFromMap(responseBody);
    if (directValue.hasRequiredDetails) return directValue;

    final data = responseBody['data'];
    if (data is Map) return _cardSetupIntentFromMap(data);

    return const _CardSetupIntent();
  }

  _CardSetupIntent _cardSetupIntentFromMap(Map responseBody) {
    return _CardSetupIntent(
      setupIntentClientSecret:
          responseBody['setup_intent_client_secret']?.toString() ??
          responseBody['setupIntentClientSecret']?.toString() ??
          '',
      customerId:
          responseBody['customer_id']?.toString() ??
          responseBody['customer']?.toString() ??
          responseBody['customerId']?.toString() ??
          '',
      ephemeralKeySecret:
          responseBody['ephemeral_key_secret']?.toString() ??
          responseBody['ephemeral_key']?.toString() ??
          responseBody['customer_ephemeral_key_secret']?.toString() ??
          responseBody['ephemeralKeySecret']?.toString() ??
          responseBody['customerEphemeralKeySecret']?.toString() ??
          '',
    );
  }

  Future<Map<String, dynamic>> _confirmTokenPurchase(
    String transactionId,
  ) async {
    final response = await _apiHelper.postApi(
      Constants.confirmTokenPurchaseUrl,
      {'transaction_id': transactionId},
    );
    final data = ApiResponse.getResponse(response) ?? response.body;
    if (data is Map<String, dynamic>) {
      final receipt = data['data'];
      if (receipt is Map<String, dynamic>) return receipt;
    }
    return <String, dynamic>{};
  }

  Map<String, dynamic> _receiptFromResponse(dynamic responseBody) {
    if (responseBody is String) {
      try {
        return _receiptFromResponse(jsonDecode(responseBody));
      } on FormatException {
        return <String, dynamic>{};
      }
    }

    if (responseBody is Map<String, dynamic>) {
      final receipt = responseBody['data'];
      if (receipt is Map<String, dynamic>) return receipt;
      if (receipt is Map) return Map<String, dynamic>.from(receipt);
      return responseBody;
    }

    if (responseBody is Map) {
      return _receiptFromResponse(Map<String, dynamic>.from(responseBody));
    }

    return <String, dynamic>{};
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
      customerId:
          responseBody['customer_id']?.toString() ??
          responseBody['customer']?.toString() ??
          responseBody['customerId']?.toString() ??
          '',
      ephemeralKeySecret:
          responseBody['ephemeral_key_secret']?.toString() ??
          responseBody['ephemeral_key']?.toString() ??
          responseBody['customer_ephemeral_key_secret']?.toString() ??
          responseBody['ephemeralKeySecret']?.toString() ??
          responseBody['customerEphemeralKeySecret']?.toString() ??
          '',
    );
  }
}

class _TokenPurchaseIntent {
  final String transactionId;
  final String paymentIntentId;
  final String clientSecret;
  final String customerId;
  final String ephemeralKeySecret;

  const _TokenPurchaseIntent({
    this.transactionId = '',
    this.paymentIntentId = '',
    this.clientSecret = '',
    this.customerId = '',
    this.ephemeralKeySecret = '',
  });

  bool get hasPaymentDetails =>
      transactionId.isNotEmpty &&
      paymentIntentId.isNotEmpty &&
      clientSecret.isNotEmpty;
}

class _CardSetupIntent {
  final String setupIntentClientSecret;
  final String customerId;
  final String ephemeralKeySecret;

  const _CardSetupIntent({
    this.setupIntentClientSecret = '',
    this.customerId = '',
    this.ephemeralKeySecret = '',
  });

  bool get hasRequiredDetails =>
      setupIntentClientSecret.isNotEmpty &&
      customerId.isNotEmpty &&
      ephemeralKeySecret.isNotEmpty;
}

class PaymentReceiptItemModel {
  final String title;
  final String value;

  const PaymentReceiptItemModel({required this.title, required this.value});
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

class PaymentCardModel {
  final String brandAsset;
  final String lastFourDigits;
  final String expiresAt;
  final String stripePaymentMethodId;
  final String cardholderName;
  final bool isDefault;

  const PaymentCardModel({
    required this.brandAsset,
    required this.lastFourDigits,
    required this.expiresAt,
    this.stripePaymentMethodId = '',
    this.cardholderName = '',
    this.isDefault = false,
  });
}
