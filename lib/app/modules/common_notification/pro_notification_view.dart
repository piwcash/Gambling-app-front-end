import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/modules/widgets/notification_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../widgets/app_text.dart';
import '../widgets/common_back_app_bar.dart';
import 'pro_notification_controller.dart';

class ProNotificationView extends GetView<ProNotificationController> {
  const ProNotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.notification),
      body: GetBuilder<ProNotificationController>(
        initState: (state) => controller.readNotification(),
        builder: (controller) {
          /// LOADING
          if (controller.isLoadNotification) {
            return NotificationShimmer();
          }

          /// EMPTY STATE
          if (controller.notificationListModel?.data?.isEmpty ?? true) {
            return Center(
              child: AppText(
                text: "No notifications found",
                textSize: 16.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w400,
                color: AppColors.darkGrey515D6C,
              ),
            );
          }

          /// LIST
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            itemCount: controller.notificationListModel?.data?.length ?? 1,
            itemBuilder: (context, index) {
              return CommonMaterialCard(
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (index == 0)
                          AppAssets.iconsJobAvailable.svg()
                        else if (index == 1)
                          AppAssets.iconsNewMessage.svg()
                        else if (index == 2)
                          AppAssets.iconsNewAgreement.svg()
                        else
                          AppAssets.iconsPaymentRelease.svg(),
                        xWidth(12.spMin),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                text:
                                    "New job available in your selected category",
                                textSize: 17.spMin,
                                fontWeight: FontWeight.w500,
                                color: AppColors.black,
                              ),
                              yHeight(2.spMin),
                              Row(
                                children: [
                                  AppAssets.iconsNoteTime.svg(),
                                  xWidth(7.spMin),
                                  AppText(
                                    text: "10 min ago",
                                    textSize: 15.spMin,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.darkGrey515D6C,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    yHeight(20.spMin),
                    AppText(
                      text: "Web Development - React Frontend Developer needed",
                      textSize: 16.spMin,
                      fontWeight: FontWeight.w400,
                      color: AppColors.darkGrey515D6C,
                    ),
                    yHeight(15.spMin),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.yellowFDC700,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: AppText(
                                text: AppStrings.viewJob,
                                textSize: 15.spMin,
                                fontWeight: FontWeight.w500,
                                color: AppColors.black,
                              ).paddingAll(12),
                            ),
                          ),
                        ),
                        15.horizontalSpace,

                        Expanded(
                          child: AppAssets.iconsMarkAsRead.svg(height: 45),
                        ),
                      ],
                    ),
                  ],
                ),
              ).paddingOnly(bottom: 15.spMin);
            },
          );
        },
      ),
    );
  }
}
