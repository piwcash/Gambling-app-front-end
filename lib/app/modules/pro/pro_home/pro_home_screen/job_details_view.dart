import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/pro/pro_bids/pro_bids_controller.dart';
import 'package:capturepro/app/modules/pro/pro_chat/pro_chat_controller.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/util/exports.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/common_back_app_bar.dart';
import '../../../widgets/custom_button.dart';

class JobDetailsView extends GetView<ProBidsController> {
  const JobDetailsView({super.key});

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
                        text:
                            controller
                                .jobDetailModel
                                ?.data
                                ?.title
                                ?.capitalize ??
                            "",
                        textSize: 18.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue101828,
                      ),
                      status(controller.jobDetailModel?.data?.category),
                    ],
                  ),
                  AppText(
                    text:
                        "Posted by ${controller.jobDetailModel?.data?.user?.fullName?.capitalize ?? ""}",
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
                            icon: AppAssets.iconsDollar.svg(width: 18),
                            text: AppStrings.budget,
                          ),
                          yHeight(10.spMin),
                          AppText(
                            text:
                                "\$${controller.jobDetailModel?.data?.minAmount ?? 0} - \$${controller.jobDetailModel?.data?.maxAmount ?? 0}",
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blue101828,
                          ),
                          yHeight(25.spMin),
                          infoRow(
                            icon: AppAssets.iconsCalendar.svg(width: 18),
                            text: AppStrings.timeLine,
                          ),
                          yHeight(10.spMin),
                          AppText(
                            text: formatDeadline(
                              controller.jobDetailModel?.data?.deadlineDate ??
                                  "",
                            ),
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
                            icon: AppAssets.iconsMapLocation.svg(width: 18),
                            text: AppStrings.location,
                          ),
                          yHeight(10.spMin),
                          AppText(
                            text:
                                controller.jobDetailModel?.data?.location ?? "",
                            textSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blue101828,
                            maxLength: 17,
                            overflow: TextOverflow.ellipsis,
                          ),
                          yHeight(25.spMin),
                          infoRow(
                            icon: AppAssets.iconsTimes.svg(width: 18),
                            text: AppStrings.posted,
                          ),
                          yHeight(10.spMin),
                          AppText(
                            text: timeAgoChat(
                              controller.jobDetailModel?.data?.createdAt ?? "",
                            ),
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
                    text: controller.jobDetailModel?.data?.description ?? "",
                    lineHeight: 1.2,
                    textSize: 14.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey6A7282,
                  ),

                  yHeight(13.spMin),
                  AppAssets.iconsRequirement.svg(),
                  yHeight(20.spMin),
                  Row(
                    children: [
                      AppText(
                        text: "03",
                        textSize: 24.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue101828,
                      ),
                      Spacer(),
                      AppText(
                        text: AppStrings.currentBid,
                        textSize: 18.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.darkGrey515D6C,
                      ),
                      xWidth(10.spMin),
                      acceptBid(),
                    ],
                  ),
                  yHeight(20.spMin),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (Get.parameters['comingFrom'] != "hide_bid") ...{
                        Expanded(
                          child: CustomButton(
                            height: 43,
                            title: AppStrings.messageCustomer,
                            backGroundColor: AppColors.white,
                            borderRadius: 12,
                            borderWidth: 1,
                            textSize: 15.spMin,
                            textFontWeight: FontWeight.w500,
                            borderColor: AppColors.greyD1D5DC,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            onTap: () {
                              final chatController =
                                  Get.isRegistered<ProChatController>()
                                  ? Get.find<ProChatController>()
                                  : Get.put(ProChatController());
                              chatController.onCreateChatRoomEvent(
                                receiverID:
                                    controller.jobDetailModel?.data?.user?.id
                                        .toString() ??
                                    "",
                              );
                              Get.toNamed(
                                Routes.PRO_CHAT,
                                parameters: {
                                  "userName":
                                      controller
                                          .jobDetailModel
                                          ?.data
                                          ?.user
                                          ?.fullName ??
                                      "",
                                  "profile":
                                      controller
                                          .jobDetailModel
                                          ?.data
                                          ?.user
                                          ?.photo ??
                                      "",
                                  "receiverID":
                                      controller.jobDetailModel?.data?.user?.id
                                          .toString() ??
                                      "",
                                },
                              );
                            },
                          ),
                        ),

                        6.horizontalSpace,
                        Expanded(
                          child: CustomButton(
                            height: 43,
                            backGroundColor: AppColors.yellowFDC700,
                            borderRadius: 12,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            textFontWeight: FontWeight.w500,
                            textSize: 16.spMin,
                            title: AppStrings.placeBid,
                            onTap: () {
                              final job = controller.jobDetailModel?.data;
                              Get.toNamed(
                                Routes.PRO_BIDS,
                                parameters: {
                                  'project_id': job?.id?.toString() ?? "",
                                  'job_title': job?.title ?? "",
                                  'budget':
                                      "\$${job?.minAmount ?? 0} - \$${job?.maxAmount ?? 0}",
                                },
                              );
                            },
                          ),
                        ),
                      },
                    ],
                  ),
                  yHeight(20.spMin),
                ],
              ),
            ),
          ],
        ).paddingAll(15),
      ),
    );
  }
}

Widget status(String? category) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: AppColors.grey6A7282.withValues(alpha: .4)),
    ),
    padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 7),
    child: AppText(
      text: category?.capitalize ?? "",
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
