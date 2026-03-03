import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../models/active_job_model.dart';
import '../customer_home_controller.dart';

class ActiveJobWidget extends StatelessWidget {
  final Data job;

  const ActiveJobWidget({
    super.key,
    required this.job,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(15),
      elevation: 0.5,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.whiteE9ECED, width: 0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _headerRow(),
              yHeight(10.h),

              /// Description
              AppText(
                text: job.description ?? "",
                textSize: 16.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w400,
                color: AppColors.darkGrey515D6C,
              ),

              yHeight(15.h),

              /// Budget + Quotes
              _budgetSection(),

              yHeight(10.h),

              /// Created Date
              AppText(
                text: AppStrings.postDayAgo,
                textSize: 14.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w400,
                color: AppColors.grey9AA0AE,
              ),

              yHeight(15.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: CustomButton(
                      height: 43,
                      title: AppStrings.viewDetails,
                      backGroundColor: AppColors.white,
                      borderRadius: 12,
                      borderWidth: 1,
                      textSize: 16.spMin,
                      textFontWeight: FontWeight.w500,
                      borderColor: AppColors.greyD1D5DC,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      onTap: () =>
                          Get.toNamed(Routes.CUSTOMER_ACTIVE_JOB_DETAILS_VIEW),
                    ),
                  ),
                  15.horizontalSpace,
                  Expanded(
                    child: CustomButton(
                      height: 43,
                      backGroundColor: AppColors.yellowFDC700,
                      borderRadius: 12,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      textFontWeight: FontWeight.w500,
                      textSize: 16.spMin,
                      title: "${AppStrings.viewQuote} (5)",
                      onTap: () => Get.toNamed(Routes.CUSTOMER_QUOTES_LIST),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ).paddingOnly(bottom: 15);
  }

  /// ---------------- HEADER ----------------
  Widget _headerRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: AppText(
            text: job.title ?? "",
            textSize: 20.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        10.horizontalSpace,
        _categoryChip(),
      ],
    );
  }

  /// ---------------- CATEGORY CHIP ----------------
  Widget _categoryChip() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.blue1447E6.withValues(alpha: .07),
        border: Border.all(
          color: AppColors.blue1447E6.withValues(alpha: .4),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 7),
      child: AppText(
        text: job.category ?? "",
        textSize: 11.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w500,
        color: AppColors.blue1447E6,
      ),
    );
  }

  /// ---------------- BUDGET + QUOTES ----------------
  Widget _budgetSection() {
    return Column(
      children: [
        _infoRow(
          icon: AppAssets.iconsBudget.svg(),
          text: "Budget: \$${job.minAmount ?? 0} - \$${job.maxAmount ?? 0}",
        ),
        yHeight(8.h),
        _infoRow(
          icon: AppAssets.iconsChatText.svg(),
          text: "${job.bidsCount ?? 0} quotes received",
        ),
      ],
    );
  }

  /// ---------------- BUTTONS ----------------
  Widget _actionButtons() {
    final controller = Get.find<CustomerHomeController>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: CustomButton(
            height: 43,
            title: AppStrings.viewDetails,
            backGroundColor: AppColors.white,
            borderRadius: 12,
            borderWidth: 1,
            textSize: 16.spMin,
            textFontWeight: FontWeight.w500,
            borderColor: AppColors.greyD1D5DC,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            onTap: () async {
              // Fetch job details before navigating
              await controller.fetchJobDetails(job.id!);

              Get.toNamed(
                Routes.CUSTOMER_ACTIVE_JOB_DETAILS_VIEW,
                arguments: job.id,
              );
            },
          ),
        ),
        15.horizontalSpace,
        Expanded(
          child: CustomButton(
            height: 43,
            backGroundColor: AppColors.yellowFDC700,
            borderRadius: 12,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            textFontWeight: FontWeight.w500,
            textSize: 16.spMin,
            title: "${AppStrings.viewQuote} (${job.bidsCount ?? 0})",
            onTap: () async {
              // Fetch job details for quotes
              await controller.fetchJobDetails(job.id!);
              // Navigate to quotes screen
            },
          ),
        ),
      ],
    );
  }
}

/// ---------------- COMMON INFO ROW ----------------
Widget _infoRow({required Widget icon, required String text}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      icon,
      xWidth(8.w),
      Expanded(
        child: AppText(
          text: text,
          textSize: 16.spMin,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w500,
          color: AppColors.darkGrey4A5464,
        ),
      ),
    ],
  );
}