import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/all_quotes_recieved_sheet.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/util/exports.dart';
import '../../../../widgets/app_text.dart';
import '../../../../widgets/common_back_app_bar.dart';
import '../../../../widgets/custom_cache_network_image_widget.dart';
import '../../customer_home_controller.dart';

class CustomerActiveJobDetailView extends GetView<CustomerHomeController> {
  const CustomerActiveJobDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.jobDetails),
      body: GetBuilder<CustomerHomeController>(
        builder: (controller) => SingleChildScrollView(
          child: Column(
            children: [
              if (controller.jobDetailsData == null) ...{
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText(
                        text: "No job details available",
                        textSize: 16.spMin,
                      ),
                    ],
                  ),
                ),
              } else ...{
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: CommonMaterialCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: AppText(
                                text: controller.jobDetailsData?.title
                                    .capitalize ?? "",
                                textSize: 18.spMin,
                                fontFamily: AppStrings.fontFamilyRocGrotesk,
                                fontWeight: FontWeight.w500,
                                color: AppColors.blue101828,
                              ),
                            ),
                            status(controller.jobDetailsData?.category ?? ""),
                          ],
                        ),
                        AppText(
                          text: "Posted by You",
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
                                  text:
                                  "\$${controller.jobDetailsData?.minAmount ??
                                      0} - \$${controller.jobDetailsData
                                      ?.maxAmount ?? 0}",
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
                                  text: _formatDate(
                                      controller.jobDetailsData!.deadlineDate),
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
                                  text: controller.jobDetailsData?.location ??
                                      "",
                                  maxLength: 20,
                                  overflow: TextOverflow.ellipsis,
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
                                  text: _formatTimeAgo(
                                      controller.jobDetailsData!.createdAt),
                                  textSize: 16.spMin,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.blue101828,
                                ),
                              ],
                            ),
                          ],
                        ),

                        AppAssets.iconsLine.svg().paddingSymmetric(
                            vertical: 20),

                        AppText(
                          text: AppStrings.jobDescription,
                          textSize: 18.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w500,
                          color: AppColors.blue101828,
                        ),
                        yHeight(10.spMin),
                        AppText(
                          text: controller.jobDetailsData?.description
                              .capitalize ?? "",
                          lineHeight: 1.2,
                          textSize: 14.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w400,
                          color: AppColors.grey6A7282,
                        ),
                        yHeight(20.spMin),

                        // Display quotes received
                        if (controller.hasBids) ...[
                          AppText(
                            text: "${controller.bidsCount} Quotes Received",
                          ),
                          yHeight(10.h),
                          yHeight(5.spMin),

                          ...controller.jobBids.take(1).map((bid) {
                            final int? userId = bid.user.id;

                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Tap image/name area -> 2 APIs -> navigate
                                Expanded(
                                  child: GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: () {
                                      if (userId == null) return;
                                      controller.openProProfileFromBid(userId);
                                    },
                                    child: Row(
                                      children: [
                                        CustomCacheNetworkImage(
                                          img: "${Constants
                                              .profilePhotoPathUrl}/${bid.user
                                              .photo}",
                                          shape: ImageShape.circle,
                                          size: 50.w,
                                        ),
                                        xWidth(10.spMin),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment
                                              .start,
                                          children: [
                                            AppText(
                                              text: bid.user.fullName
                                                  .capitalize ?? '',
                                              textSize: 16.spMin,
                                            ),
                                            yHeight(5.spMin),
                                            Row(
                                              children: [
                                                AppAssets.iconsShineStar.png(
                                                    width: 14, height: 14),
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
                                                AppAssets.iconsMilestoneCheck
                                                    .svg(width: 16, height: 16),
                                                xWidth(4.spMin),
                                                textTitle(
                                                  title: '${bid
                                                      .bidAmount} jobs',
                                                  size: 14,
                                                  fontWeight: FontWeight.w500,
                                                  color: AppColors.black0A0A0A,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                // Arrow keeps bottom sheet
                                GestureDetector(
                                  onTap: () async {
                                    await showModalBottomSheet(
                                      context: context,
                                      isScrollControlled: true,
                                      backgroundColor: Colors.transparent,
                                      builder: (
                                          _) => const AllQuotesRecievedSheet(),
                                    );
                                  },
                                  child: AppAssets.iconsArrowRight.svg(),
                                ),
                              ],
                            );
                          }),
                        ] else ...[
                          AppText(
                            text: "No quotes received yet",
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey6A7282,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              },
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return "${date.day}-${date.month} days";
  }

  String _formatTimeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return 'Just now';
    }
  }
}

Widget status(String category) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: AppColors.grey6A7282.withValues(alpha: .4)),
    ),
    padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 7),
    child: AppText(
      text: category,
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