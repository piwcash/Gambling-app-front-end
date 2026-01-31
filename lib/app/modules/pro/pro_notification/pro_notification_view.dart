import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/common/util/helper.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_strings.dart';
import '../../widgets/app_text.dart';
import '../../widgets/common_back_app_bar.dart';
import 'pro_notification_controller.dart';

class ProNotificationView extends GetView<ProNotificationController> {
  const ProNotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.notification),
      body: SingleChildScrollView(
        child: Column(
          children: [
            yHeight(15.spMin),
            ListView.builder(
              itemCount: 4,
              physics: ScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return CommonMaterialCard(
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (index == 0) ...{
                            AppAssets.iconsJobAvailable.svg(),
                          } else if (index == 1) ...{
                            AppAssets.iconsNewMessage.svg(),
                          } else if (index == 2) ...{
                            AppAssets.iconsNewAgreement.svg(),
                          } else ...{
                            AppAssets.iconsPaymentRelease.svg(),
                          },
                          xWidth(12.spMin),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  text:
                                      "New job available in your selected category",
                                  textSize: 17.spMin,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.black,
                                ),
                                yHeight(2.spMin),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    AppAssets.iconsNoteTime.svg(),
                                    xWidth(7.spMin),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: AppText(
                                        text: "10 min ago",
                                        textSize: 15.spMin,
                                        fontFamily:
                                            AppStrings.fontFamilyRocGrotesk,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.darkGrey515D6C,
                                      ),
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
                        text:
                            "Web Development - React Frontend Developer needed",
                        textSize: 16.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.darkGrey515D6C,
                        lineHeight: 1.3,
                      ),
                      yHeight(15.spMin),
                      // View job && Mark as read
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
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
            ),
          ],
        ).paddingSymmetric(horizontal: 18),
      ),
    );
  }
}
