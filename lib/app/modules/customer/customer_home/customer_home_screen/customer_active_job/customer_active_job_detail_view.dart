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
import '../../customer_home_controller.dart';

class CustomerActiveJobDetailView extends StatelessWidget {
  const CustomerActiveJobDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CustomerHomeController>();
    final jobId = Get.arguments as int?;

    // Fetch job details when building
    if (jobId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.fetchJobDetails(jobId);
      });
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.jobDetails),
      body: Obx(() {
        // Show loading state
        if (controller.isLoadingJobDetails.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // Show error if no data
        if (controller.jobDetailsData == null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  text: "No job details available",
                  textSize: 16.spMin,
                ),
                yHeight(20),
                ElevatedButton(
                  onPressed: () => Get.back(),
                  child: const Text('Go Back'),
                ),
              ],
            ),
          );
        }

        final jobData = controller.jobDetailsData!;

        return SingleChildScrollView(
          child: Column(
            children: [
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
                                text: jobData.title,
                                textSize: 18.spMin,
                                fontFamily: AppStrings.fontFamilyRocGrotesk,
                                fontWeight: FontWeight.w500,
                                color: AppColors.blue101828,
                              ),
                            ),
                            status(jobData.category),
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
                                  text: "\$${jobData.minAmount ?? 0} - \$${jobData.maxAmount ?? 0}",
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
                                  text: _formatDate(jobData.deadlineDate),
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
                                  text: jobData.location,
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
                                  text: _formatTimeAgo(jobData.createdAt),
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
                          text: jobData.description,
                          lineHeight: 1.2,
                          textSize: 14.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w400,
                          color: AppColors.grey6A7282,
                        ),
                        yHeight(20.spMin),

                        // Display quotes received
                        if (controller.hasBids) ...[
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(text: AppStrings.quoteRecieve),
                              yHeight(5.spMin),
                              ...controller.jobBids.take(1).map((bid) => Row(
                                children: [
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundImage: bid.user.photo.isNotEmpty
                                        ? NetworkImage(bid.user.photo)
                                        : null,
                                    child: bid.user.photo.isEmpty
                                        ? const Icon(Icons.person)
                                        : null,
                                  ),
                                  xWidth(10.spMin),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      AppText(
                                        text: bid.user.fullName,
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
                                            title: '${bid.agreementsCount} jobs',
                                            size: 14,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.black0A0A0A,
                                          ),
                                          xWidth(69.spMin),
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
                              ).paddingAll(15)),
                            ],
                          ),
                        ] else ...[
                          AppText(
                            text: "No quotes received yet",
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey6A7282,
                          ),
                        ],
                      ]),
                ),
              )
            ],
          ),
        );
      }),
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