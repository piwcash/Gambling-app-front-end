import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

class TopUpController extends GetxController {
  final manualAmountController = TextEditingController();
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

  void selectVotePackage(int index) {
    if (index < 0 || index >= votePackages.length) return;
    selectedVotePackageIndex.value = index;
  }

  VotePackageModel? get selectedVotePackage => votePackages.isEmpty
      ? null
      : votePackages[selectedVotePackageIndex.value];

  String get successfulVoteMessage {
    final package = selectedVotePackage;
    if (package == null) return 'Votes have been added to your account.';

    return '${package.votes.toLowerCase()} have been added to your account.';
  }

  @override
  void onClose() {
    manualAmountController.dispose();
    cardNumberController.dispose();
    cardholderNameController.dispose();
    expiryDateController.dispose();
    cvvController.dispose();
    super.onClose();
  }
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
