import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/home/home_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class WalletView extends StatelessWidget {
  const WalletView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(15.w, 10.h, 15.w, 28.h),
          children: [
            const CommonHeader(title: 'Wallet'),
            yHeight(22.h),
            const _WalletBalanceCard(),
            yHeight(18.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Get.toNamed(Routes.VOTE_BALANCE),
                  child: AppAssets.iconsAddToken.svg(),
                ),
                GestureDetector(
                  onTap: () => Get.toNamed(Routes.Withdrawal),
                  child: AppAssets.iconsWithdraw.svg(),
                ),
                GestureDetector(
                  onTap: () => Get.toNamed(Routes.RECENT_TRANSACTION),
                  child: AppAssets.iconsTransaction.svg(),
                ),
              ],
            ),
            yHeight(18.h),
            AppText(
              text: 'Recent Transactions',
              textSize: 14.spMin,
              color: AppColors.whiteFCFDFD,
              fontWeight: FontWeight.w700,
              fontFamily: AppStrings.fontFamilyManrope,
            ),
            yHeight(10.h),
            for (final transaction in transactions) ...[
              _TransactionItem(transaction: transaction),
              if (transaction != transactions.last) yHeight(10.h),
            ],
          ],
        ),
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

class _TransactionItem extends StatelessWidget {
  final TransactionItemData transaction;

  const _TransactionItem({required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          transaction.icon.svg(),
          xWidth(9.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: transaction.title,
                  color: AppColors.whiteFCFDFD,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
                yHeight(2.h),
                AppText(
                  text: transaction.date,
                  textSize: 12.spMin,
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
              ],
            ),
          ),
          AppText(
            text: transaction.amount,
            color: transaction.amountColor,
            fontWeight: FontWeight.w700,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
        ],
      ),
    );
  }
}
