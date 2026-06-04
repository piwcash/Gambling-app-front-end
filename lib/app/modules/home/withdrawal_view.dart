import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class WithdrawalView extends StatelessWidget {
  const WithdrawalView({super.key});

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
                  const CommonHeader(title: 'Vote Balance'),
                  yHeight(22.h),
                  const _WalletBalanceCard(),
                  yHeight(18.h),
                  CustomTextField(
                    controller: TextEditingController(),
                    label: 'Enter withdrawal amount',
                    hintText: '\$0.00',
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'^\d*\.?\d{0,2}'),
                      ),
                    ],
                    prefixIcon: AppText(
                      text: '\$',
                      textSize: 14.spMin,
                      color: AppColors.whiteFCFDFD,
                      fontWeight: FontWeight.w800,
                      fontFamily: AppStrings.fontFamilyManrope,
                    ),
                  ),
                  yHeight(18.h),
                  AppText(
                    text: 'Minimum Withdrawal: \$10',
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
                            isSelected: amount == _withdrawalAmounts.first,
                          ),
                        ),
                        if (amount != _withdrawalAmounts.last) xWidth(12.w),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(15.w, 0, 15.w, 30.h),
              child: CommonButton(title: 'Continue'),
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

  const _WithdrawalAmountChip({required this.amount, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}

class _WalletBalanceCard extends StatelessWidget {
  const _WalletBalanceCard();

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
                    text: '1,500 Tokens',
                    textSize: 30.spMin,
                    color: AppColors.whiteFCFDFD,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppStrings.fontFamilyManrope,
                  ),
                  yHeight(3.h),
                  AppText(
                    text: '= \$150.00',
                    textSize: 14.spMin,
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

const List<String> _withdrawalAmounts = ['\$10', '\$20', '\$30', 'All'];
