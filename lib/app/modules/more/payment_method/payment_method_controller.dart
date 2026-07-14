import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/card_listing_model.dart';
import '../../../common_widget/custome_loader.dart';
import '../../../data/api_response.dart';

class PaymentMethodController extends GetxController {
  final cardNumberController = TextEditingController();
  final cardholderNameController = TextEditingController();
  final expiryDateController = TextEditingController();
  final cvvController = TextEditingController();
  final RxInt selectedVotePackageIndex = 0.obs;
  final RxInt selectedPaymentCardIndex = 0.obs;
  final ApiHelper _apiHelper = ApiHelper.to;
  CardListingModel? cardListingModel;
  bool isGettingCards = false;

  final RxList<VotePackageModel> votePackages = <VotePackageModel>[
    const VotePackageModel(
      votes: '10 Votes',
      price: '\$2.00',
      color: AppColors.amaranth,
    ),
    const VotePackageModel(
      votes: '25 Votes',
      price: '\$5.00',
      color: AppColors.grey929292,
    ),
    const VotePackageModel(
      votes: '100 Votes',
      price: '\$15.00',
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
      cards.isEmpty ? null : cards[selectedPaymentCardIndex.value];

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
  void onClose() {
    cardNumberController.dispose();
    cardholderNameController.dispose();
    expiryDateController.dispose();
    cvvController.dispose();
    super.onClose();
  }

  // Add New Card
  Future<void> addCard() async {
    final cardNumber = cardNumberController.text.trim();
    final cardholderName = cardholderNameController.text.trim();
    final cvv = cvvController.text.trim();
    final expiry = _parseExpiryDate(expiryDateController.text.trim());

    if (cardNumber.length < 12) {
      _showCardError('Please enter a valid card number.');
      return;
    }
    if (cardholderName.isEmpty) {
      _showCardError('Please enter cardholder name.');
      return;
    }
    if (expiry == null) {
      _showCardError('Please enter expiry date in MM/YY format.');
      return;
    }
    if (cvv.length < 3) {
      _showCardError('Please enter a valid CVV.');
      return;
    }
    CustomLoaders.showLoading();
    update();
    try {
      await Stripe.instance.dangerouslyUpdateCardDetails(
        CardDetails(
          number: cardNumber,
          expirationMonth: expiry.month,
          expirationYear: expiry.year,
          cvc: cvv,
        ),
      );

      final paymentMethod = await Stripe.instance.createPaymentMethod(
        params: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(
            billingDetails: BillingDetails(name: cardholderName),
          ),
        ),
      );

      final response = await _apiHelper.postApi(Constants.addCardUrl, {
        'stripe_payment_method_id': paymentMethod.id,
        'cardholder_name': cardholderName,
        'brand': _cardBrand(cardNumber),
        'last_four': cardNumber.substring(cardNumber.length - 4),
        'expiry_month': expiry.month,
        'expiry_year': expiry.year,
        'is_default': cards.isEmpty ? 1 : 0,
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      Get.back();
      await getCards();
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
  Future<void> deleteCard(int? cardId) async {
    if (cardId == null) {
      Get.snackbar("Error", "Card id not found.", colorText: AppColors.white);
      return;
    }

    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.deleteApi(
        '${Constants.addCardUrl}/$cardId',
      );
      ApiResponse.getResponse(response);
      cardListingModel?.data?.removeWhere((card) => card.id == cardId);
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
          );
        })
        .where((card) => card.lastFourDigits.isNotEmpty)
        .toList();
  }

  _CardExpiry? _parseExpiryDate(String value) {
    final parts = value.split('/');
    if (parts.length != 2) return null;

    final month = int.tryParse(parts[0]);
    final year = int.tryParse(parts[1]);
    if (month == null || year == null || month < 1 || month > 12) return null;

    return _CardExpiry(month: month, year: year < 100 ? 2000 + year : year);
  }

  String _cardBrand(String cardNumber) {
    if (cardNumber.startsWith('4')) return 'visa';
    if (RegExp(r'^(5[1-5]|2[2-7])').hasMatch(cardNumber)) {
      return 'mastercard';
    }
    return 'card';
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
}

class _CardExpiry {
  final int month;
  final int year;

  const _CardExpiry({required this.month, required this.year});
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

  const PaymentCardModel({
    required this.brandAsset,
    required this.lastFourDigits,
    required this.expiresAt,
  });
}
