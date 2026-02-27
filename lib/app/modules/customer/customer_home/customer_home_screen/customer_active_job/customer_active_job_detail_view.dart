import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/all_quotes_recieved_sheet.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/util/exports.dart';
import '../../../../../constants/app_colors.dart';
import '../../../../../constants/app_strings.dart';
import '../../../../widgets/app_text.dart';
import '../../../../widgets/common_back_app_bar.dart';

class CustomerActiveJobDetailView extends StatelessWidget {
  const CustomerActiveJobDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.jobDetails),
      body: SingleChildScrollView(
        child: Column(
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
                    yHeight(10.spMin),
                    AppText(
                      text: AppStrings.kitchenSink,
                      lineHeight: 1.2,
                      textSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey6A7282,
                    ),
                    yHeight(10.spMin),
                    AppText(
                      text: AppStrings.someOneto,
                      textSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey6A7282,
                    ),
                    yHeight(13.spMin),
                    AppText(
                      text: AppStrings.inspect,
                      textSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey6A7282,
                    ),
                    yHeight(13.spMin),
                    AppText(
                      text: AppStrings.doubleBasic,
                      textSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey6A7282,
                      lineHeight: 1.2,
                    ),
                    yHeight(13.spMin),
                    AppAssets.iconsRequirement.svg(),

                    yHeight(20.spMin),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(text: AppStrings.quoteRecieve),
                        yHeight(5.spMin),
                        Row(
                          children: [
                            AppAssets.iconsGuideuser.png(width: 40, height: 40),
                            xWidth(10.spMin),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                yHeight(20),
                                AppText(
                                  text: 'Sarah Johnson',
                                  textSize: 16.spMin,
                                ),

                                yHeight(5.spMin),

                                Row(
                                  children: [
                                    AppAssets.iconsShineStar.png(
                                      width: 14,
                                      height: 14,
                                    ),
                                    xWidth(4.spMin),
                                    textTitle(
                                      title: '4.5',
                                      size: 14,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.black0A0A0A,
                                    ),
                                    xWidth(4.spMin),
                                    textTitle(
                                      title: '(83 review)',
                                      size: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    xWidth(10.spMin),

                                    AppAssets.iconsMilestoneCheck.svg(
                                      width: 16,
                                      height: 16,
                                    ),

                                    xWidth(4.spMin),
                                    textTitle(
                                      title: '245 jobs',
                                      size: 14,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.black0A0A0A,
                                    ),
                                    xWidth(80.spMin),

                                    GestureDetector(
                                      onTap: () async {
                                        await showModalBottomSheet(
                                          context: context,
                                          isScrollControlled: true,
                                          backgroundColor: Colors.transparent,
                                          builder: (_) => const AllQuotesRecievedSheet(),
                                        );
                                      },
                                      child: AppAssets.iconsArrowRight.svg(),
                                    ),



                                    yHeight(10.spMin),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ).paddingAll(15),
                      ],
                    ),
                  ]),
            )],
        ),
      ),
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

Widget acceptBid() {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: AppColors.greyD08700.withValues(alpha: .4)),
    ),
    padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 7),
    child: AppText(
      text: AppStrings.acceptBids,
      textSize: 12.spMin,
      fontFamily: AppStrings.fontFamilyRocGrotesk,
      fontWeight: FontWeight.w500,
      color: AppColors.grey894B00,
    ),
  );
}

