import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/home/home_controller.dart';

class WithdrawalView extends StatefulWidget {
  const WithdrawalView({super.key});

  @override
  State<WithdrawalView> createState() => _WithdrawalViewState();
}

class _WithdrawalViewState extends State<WithdrawalView> {
  final TextEditingController _amountController = TextEditingController();
  final HomeController _homeController = Get.find<HomeController>();
  String? _selectedAmount;

  bool get _hasAmount =>
      _selectedAmount != null ||
      (double.tryParse(_amountController.text.trim()) ?? 0) > 0;

  String get _withdrawalAmount =>
      (_selectedAmount ?? _amountController.text.trim()).replaceAll(' HTG', '');

  String get _currentTokens {
    final arguments = Get.arguments;
    if (arguments is Map) {
      return arguments['currentTokens']?.toString() ?? '0';
    }
    return '0';
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _selectAmount(String amount) {
    setState(() {
      _selectedAmount = amount;
      _amountController.clear();
    });
  }

  void _onManualAmountChanged(String value) {
    setState(() {
      if (value.isNotEmpty) _selectedAmount = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(15.w, 10.h, 15.w, 24.h),
                children: [
                  const CommonHeader(title: 'Withdraw'),
                  yHeight(22.h),
                  _WalletBalanceCard(tokens: _currentTokens),
                  yHeight(18.h),
                  CustomTextField(
                    controller: _amountController,
                    label: 'Enter withdrawal amount',
                    hintText: '0.00',
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'^\d*\.?\d{0,2}'),
                      ),
                    ],
                    onChanged: _onManualAmountChanged,
                    prefixIcon: AppText(
                      text: 'HTG',
                      textSize: 14.spMin,
                      color: AppColors.whiteFCFDFD,
                      fontWeight: FontWeight.w800,
                      fontFamily: AppStrings.fontFamilyManrope,
                    ),
                  ),
                  yHeight(18.h),
                  AppText(
                    text: 'Convenience fee: 5%',
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                    fontFamily: AppStrings.fontFamilyManrope,
                  ),
                  yHeight(18.h),
                  Row(
                    children: [
                      for (final amount in _withdrawalAmounts) ...[
                        Expanded(
                          child: _WithdrawalAmountChip(
                            amount: amount,
                            isSelected: amount == _selectedAmount,
                            onTap: () => _selectAmount(amount),
                          ),
                        ),
                        if (amount != _withdrawalAmounts.last) xWidth(12.w),
                      ],
                    ],
                  ),
                  yHeight(24.h),
                  AppText(
                    text:
                        'Estimated fee: ${((double.tryParse(_withdrawalAmount) ?? 0) * .05).toStringAsFixed(2)} HTG',
                  ),
                  yHeight(10.h),
                  AppText(
                    text:
                        'Estimated amount received: ${((double.tryParse(_withdrawalAmount) ?? 0) * .95).toStringAsFixed(2)} HTG',
                  ),
                  yHeight(10.h),
                  const AppText(
                    text:
                        'Final fee and amount are confirmed when your withdrawal is processed.',
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(15.w, 0, 15.w, 30.h),
              child: CommonButton(
                title: 'Continue',
                onPressed: _hasAmount
                    ? () {
                        FocusManager.instance.primaryFocus?.unfocus();
                        _homeController.withdrawalCall(
                          amount: _withdrawalAmount,
                        );
                      }
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WithdrawalAmountChip extends StatelessWidget {
  final String amount;
  final bool isSelected;
  final VoidCallback onTap;

  const _WithdrawalAmountChip({
    required this.amount,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 33.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.amaranth : AppColors.transparent,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected
                ? AppColors.amaranth
                : AppColors.white.withValues(alpha: 0.12),
          ),
        ),
        child: AppText(
          text: amount,
          color: AppColors.whiteFCFDFD,
          fontWeight: FontWeight.w700,
          fontFamily: AppStrings.fontFamilyManrope,
        ),
      ),
    );
  }
}

class _WalletBalanceCard extends StatelessWidget {
  final String tokens;

  const _WalletBalanceCard({required this.tokens});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90.h,
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF521F25), Color(0xFFCF4046), Color(0xFF1D1F22)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1B0306), Color(0xFF06080A)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(11.r),
        ),
        child: Row(
          children: [
            AppAssets.imagesBlcVote.png(width: 70.w),
            xWidth(10.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: 'Available Balance',
                    textSize: 14.spMin,
                    color: AppColors.grey929292,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppStrings.fontFamilyManrope,
                  ),
                  yHeight(3.h),
                  AppText(
                    text: '$tokens Tokens',
                    textSize: 30.spMin,
                    color: AppColors.whiteFCFDFD,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppStrings.fontFamilyManrope,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const List<String> _withdrawalAmounts = [
  '100 HTG',
  '250 HTG',
  '500 HTG',
  '1000 HTG',
];
