import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

class PaymentMethodController extends GetxController {
  final cardNumberController = TextEditingController();
  final cardholderNameController = TextEditingController();
  final expiryDateController = TextEditingController();
  final cvvController = TextEditingController();

  final RxInt selectedVotePackageIndex = 0.obs;
  final RxInt selectedPaymentCardIndex = 0.obs;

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
    const PaymentCardModel(
      brandAsset: AppAssets.imagesVisaCard,
      lastFourDigits: '4242',
      expiresAt: '12/36',
    ),
    const PaymentCardModel(
      brandAsset: AppAssets.imagesMarterCard,
      lastFourDigits: '9292',
      expiresAt: '12/36',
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
