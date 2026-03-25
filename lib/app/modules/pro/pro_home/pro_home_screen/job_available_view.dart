import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/pro/pro_bids/pro_bids_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_button.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JobAvailableWidget extends StatelessWidget {
  final String title;
  final String category;
  final String postedBy;
  final String? budget;
  final String? location;
  final String? createDate;
  final String? jobID;

  const JobAvailableWidget({
    super.key,
    required this.title,
    required this.category,
    required this.postedBy,
    this.location,
    this.budget,
    this.jobID,
    this.createDate,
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
              yHeight(5.h),
              AppText(
                text: "Posted by ${postedBy.capitalize}",
                textSize: 16.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w400,
                color: AppColors.darkGrey515D6C,
              ),
              yHeight(15.h),
              _budget(),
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
                          Get.put(ProBidsController()).jobDetailCall(jobID),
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
                      title: AppStrings.bidNow,
                      onTap: () => Get.toNamed(
                        Routes.PRO_BIDS,
                        parameters: {
                          'project_id': jobID ?? "",
                          'job_title': title,
                          'budget': budget ?? "0",
                        },
                      ),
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
        color: AppColors.darkGreen008236.withValues(alpha: .07),
        border: Border.all(
          color: AppColors.darkGreen008236.withValues(alpha: .4),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 7),
      child: AppText(
        text: category,
        textSize: 12.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w500,
        color: AppColors.darkGreen008236,
      ),
    );
  }

  /// Budget and location, hours
  Widget _budget() {
    return Column(
      children: [
        _infoRow(icon: AppAssets.iconsBudget.svg(), text: "Budget: $budget"),
        yHeight(8.h),
        _infoRow(icon: AppAssets.iconsMapLocation.svg(), text: location ?? ""),
        yHeight(8.h),
        _infoRow(
          icon: AppAssets.iconsTimes.svg(),
          text: timeAgoChat(createDate ?? ""),
        ),
      ],
    );
  }
}

Widget _infoRow({required Widget icon, required String text}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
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
