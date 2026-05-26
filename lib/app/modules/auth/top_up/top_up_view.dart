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
import 'package:sportbetting/app/modules/auth/top_up/top_up_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class TopUpView extends GetView<TopUpController> {
  const TopUpView({super.key});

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
              CommonHeader(title: "Top Up"),
              yHeight(18.h),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(bottom: 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                      CustomTextField(
                        controller: controller.manualAmountController,
                        label: 'Add Manual',
                        hintText: '\$0.00',
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*\.?\d{0,2}'),
                          ),
                        ],
                        prefixIcon: Icon(
                          Icons.add_card_outlined,
                          size: 14.w,
                          color: AppColors.whiteFCFDFD,
                        ),
                        labelTrailing: AppText(
                          text: '\$0.20 per vote',
                          textSize: 12.spMin,
                          fontWeight: FontWeight.w400,
                          color: AppColors.white,
                          fontFamily: AppStrings.fontFamilyManrope,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              CommonButton(
                title: "Pay \$2.00",
                onPressed: () => Get.toNamed(Routes.TOP_UP_PAYMENT),
              ),
              yHeight(30.h),
            ],
          ),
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
