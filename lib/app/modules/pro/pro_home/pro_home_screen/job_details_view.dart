import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import '../../../../common/util/exports.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/common_back_app_bar.dart';

class JobDetailsView extends StatelessWidget {
  const JobDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.jobDetails),
      body: Column(
        children: [
          CommonMaterialCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      text: "Kitchen Sink Repair Needed",
                      textSize: 18.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w500,
                      color: AppColors.blue101828,
                    ),
                    status(),
                  ],
                ),
                AppText(
                  text: "Posted by Sarah M",
                  textSize: 16.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey6A7282,
                ),
                yHeight(20.spMin),
                // Budget || Location || Timeline
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        infoRow(
                          icon: AppAssets.iconsDollar.svg(),
                          text: AppStrings.budget,
                        ),
                        yHeight(10.spMin),
                        AppText(
                          text: "\$898 - \$250",
                          textSize: 16.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blue101828,
                        ),
                        yHeight(25.spMin),
                        infoRow(
                          icon: AppAssets.iconsCalendar.svg(),
                          text: AppStrings.timeLine,
                        ),
                        yHeight(10.spMin),
                        AppText(
                          text: "1-2 days",
                          textSize: 16.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blue101828,
                        ),
                      ],
                    ),
                    xWidth(40.spMin),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        infoRow(
                          icon: AppAssets.iconsMapLocation.svg(),
                          text: AppStrings.location,
                        ),
                        yHeight(10.spMin),
                        AppText(
                          text: "San Francisco, CA",
                          textSize: 16.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blue101828,
                        ),
                        yHeight(25.spMin),
                        infoRow(
                          icon: AppAssets.iconsTimes.svg(),
                          text: AppStrings.posted,
                        ),
                        yHeight(10.spMin),
                        AppText(
                          text: "2 hours ago",
                          textSize: 16.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blue101828,
                        ),
                      ],
                    ),
                  ],
                ),
                AppAssets.iconsLine.svg().paddingSymmetric(vertical: 20),
                AppText(
                  text: AppStrings.jobDescription,
                  textSize: 18.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blue101828,
                ),
              ],
            ),
          ),
        ],
      ).paddingAll(15),
    );
  }
}

Widget status() {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: AppColors.grey6A7282.withValues(alpha: .4)),
    ),
    padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 7),
    child: AppText(
      text: "Plumbing",
      textSize: 12.spMin,
      fontFamily: AppStrings.fontFamilyRocGrotesk,
      fontWeight: FontWeight.w500,
      color: AppColors.blue4A5565,
    ),
  );
}

Widget infoRow({required Widget icon, required String text}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      icon,
      xWidth(8.w),
      AppText(
        text: text,
        textSize: 16.spMin,
        fontFamily: AppStrings.fontFamilyRocGrotesk,
        fontWeight: FontWeight.w400,
        color: AppColors.grey6A7282,
      ),
    ],
  );
}
