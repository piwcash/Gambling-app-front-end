import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

import 'payment_method_controller.dart';

class VoteBalanceView extends GetView<PaymentMethodController> {
  const VoteBalanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              yHeight(10.h),
              CommonHeader(title: "Vote Balance"),
              yHeight(18.h),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(bottom: 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _BalanceCard(),
                      yHeight(15.h),
                      sectionTitle(title: 'CHOOSE PACKAGE'),
                      yHeight(10.h),
                      Obx(
                        () => Column(
                          children: List.generate(
                            controller.votePackages.length,
                            (index) {
                              return Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: _PackageTile(
                                  package: controller.votePackages[index],
                                  isSelected:
                                      controller
                                          .selectedVotePackageIndex
                                          .value ==
                                      index,
                                  onTap: () =>
                                      controller.selectVotePackage(index),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      yHeight(4.h),
                      Row(
                        children: [
                          sectionTitle(title: 'PAYMENT METHOD'),
                          const Spacer(),
                          AppText(
                            text: 'Secure & Encrypted',
                            textSize: 14.spMin,
                            color: AppColors.greC9C9C9,
                            fontWeight: FontWeight.w400,
                            fontFamily: AppStrings.fontFamilyManrope,
                          ),
                          xWidth(4.w),
                          AppAssets.iconsShieldCheck.svg(
                            width: 12.w,
                            height: 12.w,
                            color: AppColors.green00C951,
                          ),
                        ],
                      ),
                      yHeight(10.h),
                      Obx(
                        () => Column(
                          children: List.generate(controller.cards.length, (
                            index,
                          ) {
                            return Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: _PaymentCardTile(
                                card: controller.cards[index],
                                isSelected:
                                    controller.selectedPaymentCardIndex.value ==
                                    index,
                                onTap: () =>
                                    controller.selectPaymentCard(index),
                              ),
                            );
                          }),
                        ),
                      ),
                      _AddNewCardTile(
                        onTap: () => Get.toNamed(Routes.ADD_NEW_CARD),
                      ),
                      yHeight(15.h),
                      const _OrPayWithDivider(),
                      yHeight(15.h),
                      Row(
                        children: [
                          Expanded(
                            child: _WalletButton(
                              asset: AppAssets.iconsAppleTrans,
                              label: 'Pay',
                              logoWidth: 20.w,
                            ),
                          ),
                          xWidth(15.w),
                          Expanded(
                            child: _WalletButton(
                              asset: AppAssets.iconsGoogleTrans,
                              label: 'Pay',
                              logoWidth: 18.w,
                            ),
                          ),
                        ],
                      ),
                      yHeight(20.h),
                      CommonButton(
                        title: "Pay \$2.00",
                        onPressed: () => Get.toNamed(Routes.PAYMENT_SUCCESS),
                      ),
                      yHeight(15.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard();

  @override
  Widget build(BuildContext context) {
    return Container(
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
        height: 60.h,
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1B0306), Color(0xFF06080A)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(11.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppAssets.imagesBalance.png(
              width: 50.w,
              height: 40.h,
              fit: BoxFit.contain,
            ),
            xWidth(8.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: '120',
                    textSize: 24.spMin,
                    color: AppColors.whiteFCFDFD,
                    fontWeight: FontWeight.w600,
                    fontFamily: AppStrings.fontFamilyManrope,
                  ),
                  AppText(
                    text: 'Vote Balance',
                    color: AppColors.grey929292,
                    textSize: 12.spMin,
                    fontWeight: FontWeight.w400,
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

Widget sectionTitle({String? title}) {
  return AppText(
    text: title!,
    fontWeight: FontWeight.w500,
    color: AppColors.grey929292,
    fontFamily: AppStrings.fontFamilyManrope,
  );
}

class _PackageTile extends StatelessWidget {
  final VotePackageModel package;
  final bool isSelected;
  final VoidCallback onTap;

  const _PackageTile({
    required this.package,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.amaranth.withValues(alpha: 0.12)
              : AppColors.black0D1114,
          borderRadius: BorderRadius.circular(11.r),
          border: Border.all(
            color: isSelected
                ? AppColors.redFF2C32
                : AppColors.white.withValues(alpha: 0.06),
            width: 0.4,
          ),
        ),
        child: Row(
          children: [
            AppAssets.imagesBlcVote.png(width: 50.w),
            xWidth(5.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: package.votes,
                    textSize: 20.spMin,
                    fontWeight: FontWeight.w600,
                    color: AppColors.whiteFCFDFD,
                    fontFamily: AppStrings.fontFamilyManrope,
                  ),
                  AppText(
                    text: 'Valid for 30 days',
                    textSize: 12.spMin,
                    fontWeight: FontWeight.w500,
                    color: AppColors.grey929292,
                    fontFamily: AppStrings.fontFamilyManrope,
                  ),
                ],
              ),
            ),
            AppText(
              text: package.price,
              fontWeight: FontWeight.w700,
              color: AppColors.whiteFCFDFD,
              fontFamily: AppStrings.fontFamilyManrope,
            ),
            xWidth(15.w),
            _RadioIndicator(isSelected: isSelected),
          ],
        ),
      ),
    );
  }
}

class _PaymentCardTile extends StatelessWidget {
  final PaymentCardModel card;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentCardTile({
    required this.card,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 55.h,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: AppColors.black0D1114,
          borderRadius: BorderRadius.circular(6.r),
          border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
        ),
        child: Row(
          children: [
            Container(
              width: 35.w,
              height: 35.w,
              padding: EdgeInsets.all(5.w),
              decoration: BoxDecoration(
                color: AppColors.black1C2024,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Image.asset(card.brandAsset, fit: BoxFit.contain),
            ),
            xWidth(9.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Flexible(
                        child: AppText(
                          text: '••••  ••••  ••••',
                          textSize: 17.spMin,
                          color: AppColors.whiteFCFDFD,
                          fontWeight: FontWeight.w600,
                          maxlines: 1,
                        ),
                      ),
                      xWidth(9.w),
                      AppText(
                        text: card.lastFourDigits,
                        textSize: 18.spMin,
                        color: AppColors.whiteFCFDFD,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  AppText(
                    text: 'Expires ${card.expiresAt}',
                    textSize: 14.spMin,
                    color: AppColors.grey929292,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ),
            _RadioIndicator(isSelected: isSelected),
          ],
        ),
      ),
    );
  }
}

class _AddNewCardTile extends StatelessWidget {
  final VoidCallback onTap;

  const _AddNewCardTile({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 45.h,
        padding: EdgeInsets.symmetric(horizontal: 13.w),
        decoration: BoxDecoration(
          color: AppColors.black0D1114,
          borderRadius: BorderRadius.circular(6.r),
          border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
        ),
        child: Row(
          children: [
            Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.redFF2C32),
              ),
              child: Icon(Icons.add, size: 10.w, color: AppColors.redFF2C32),
            ),
            xWidth(7.w),
            AppText(
              text: 'Add New Card',
              fontWeight: FontWeight.w600,
              color: AppColors.redFF2C32,
            ),
            const Spacer(),
            AppAssets.iconsChevronDown.svg(),
          ],
        ),
      ),
    );
  }
}

class _OrPayWithDivider extends StatelessWidget {
  const _OrPayWithDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(color: AppColors.white.withValues(alpha: 0.08)),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 9.w),
          child: AppText(
            text: 'OR PAY WITH',
            textSize: 12.spMin,
            fontWeight: FontWeight.w400,
            color: AppColors.grey929292,
          ),
        ),
        Expanded(
          child: Divider(color: AppColors.white.withValues(alpha: 0.08)),
        ),
      ],
    );
  }
}

class _WalletButton extends StatelessWidget {
  final String asset;
  final String label;
  final double logoWidth;

  const _WalletButton({
    required this.asset,
    required this.label,
    required this.logoWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45.h,
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          asset.svg(width: logoWidth, height: 18.w),
          xWidth(6.w),
          AppText(
            text: label,
            textSize: 20.spMin,
            fontWeight: FontWeight.w600,
            color: AppColors.whiteFCFDFD,
          ),
        ],
      ),
    );
  }
}

class _RadioIndicator extends StatelessWidget {
  final bool isSelected;

  const _RadioIndicator({required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: 18.w,
      height: 18.w,
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? AppColors.redFF2C32 : AppColors.grey36454C,
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? AppColors.redFF2C32 : AppColors.transparent,
        ),
      ),
    );
  }
}
