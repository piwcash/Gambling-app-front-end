import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ActiveJobWidget extends StatelessWidget {
  final String title;
  final String category;
  final String description;

  const ActiveJobWidget({
    super.key,
    required this.title,
    required this.category,
    required this.description,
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
              AppText(
                text: description,
                textSize: 16.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w400,
                color: AppColors.darkGrey515D6C,
              ),
              yHeight(15.h),
              _budget(),
              yHeight(10.h),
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

  ///  Top Row: Title + Category Badge
  Widget _headerRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppText(
          text: title,
          textSize: 20.spMin,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w500,
        ),
        _categoryChip(),
      ],
    );
  }

  ///  Category Badge
  Widget _categoryChip() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.blue1447E6.withValues(alpha: .07),
        border: Border.all(color: AppColors.blue1447E6.withValues(alpha: .4)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 7),
      child: AppText(
        text: category,
        textSize: 11.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w500,
        color: AppColors.blue1447E6,
      ),
    );
  }

  /// Budget and location, hours
  Widget _budget() {
    return Column(
      children: [
        _infoRow(
          icon: AppAssets.iconsBudget.svg(),
          text: "Budget: \$90 - \$100",
        ),
        yHeight(8.h),
        _infoRow(
          icon: AppAssets.iconsChatText.svg(),
          text: "5 quotes received",
        ),
      ],
    );
  }
}

Widget _infoRow({required Widget icon, required String text}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      icon,
      xWidth(8.w),
      AppText(
        text: text,
        textSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w500,
        color: AppColors.darkGrey4A5464,
      ),
    ],
  );
}
