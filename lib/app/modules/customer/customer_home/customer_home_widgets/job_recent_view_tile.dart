import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/models/recent_job_model.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_controller.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_padding_container.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/constants.dart';
import '../../../../routes/app_pages.dart';
import '../../../pro/pro_chat/pro_chat_controller.dart';

class JobRecentViewTile extends StatelessWidget {
  final RecentJobData recentJob;

  const JobRecentViewTile({
    super.key,
    required this.recentJob,
  });

  @override
  Widget build(BuildContext context) {
    final user = recentJob.user;

    return Container(
      width: context.width * 0.86,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              CommonPaddingContainer(
                padding: EdgeInsets.all(15.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomCacheNetworkImage(
                      img: "${Constants.profilePhotoPathUrl}/${user?.photo}",
                      shape: ImageShape.circle,
                      size: 50.w,
                    ),
                    xWidth(10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: user?.businessName?.capitalize ??
                                user?.fullName?.capitalize ??
                                "N/A",
                            textSize: 18.spMin,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          yHeight(5.spMin),
                          Row(
                            children: [
                              AppAssets.iconsLocation.svg(
                                width: 15,
                                color: AppColors.black,
                              ),
                              xWidth(5.spMin),
                              Expanded(
                                child: AppText(
                                  text: user?.location ?? "N/A",
                                  textSize: 16.spMin,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  color: AppColors.blue4A5565,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          yHeight(2.spMin),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              AppAssets.iconsShineStar.png(width: 18),
                              Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: AppText(
                                  text: " ${user?.experience ?? "5"}",
                                  textSize: 16.spMin,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  color: AppColors.black,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: AppText(
                                  text: " (reviews)",
                                  textSize: 16.spMin,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                                  color: AppColors.blue4A5565,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              /// Close (delete) button
              Positioned(
                right: 5,
                top: 5,
                child: InkWell(
                  onTap: () async {
                    final userId = user?.id;

                    if (userId == null) {
                      Get.snackbar("Error", "User id not found");
                      return;
                    }

                    final controller = Get.find<CustomerHomeController>();
                    await controller.deleteRecentJobByUserId(userId);
                  },
                  child: const Icon(Icons.close, size: 15),
                ),
              ),
            ],
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: AppColors.greyD1D5DC,
          ),
          Row(
            children: [
              /// VIEW PROFILE
              Expanded(
                child: GestureDetector(
                  onTap: () async {
                    final userId = user?.id;

                    if (userId == null) {
                      Get.snackbar("Error", "User id not found");
                      return;
                    }

                    // Call API first, then controller navigates and passes user_id
                    final controller = Get.find<CustomerHomeController>();
                    await controller.proBusinessDetail(userId);
                  },
                  child: Padding(
                    padding: EdgeInsets.all(1.w),
                    child: AppAssets.iconsViewProfile.svg(),
                  ),
                ),
              ),

              /// CONTACT
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    final receiverID = user?.id?.toString() ?? "";
                    final userName = user?.fullName ?? "";
                    final profile = user?.photo ?? "";

                    if (receiverID.isEmpty) {
                      Get.snackbar("Error", "User id not found");
                      return;
                    }

                    final chatController = Get.isRegistered<ProChatController>()
                        ? Get.find<ProChatController>()
                        : Get.put(ProChatController());
                    chatController.onCreateChatRoomEvent(
                        receiverID: receiverID);
                    Get.toNamed(
                      Routes.PRO_CHAT,
                      parameters: {
                        "userName": userName,
                        "profile": profile,
                        "receiverID": receiverID,
                      },
                    );
                  },
                  child: Padding(
                    padding: EdgeInsets.all(1.w),
                    child: AppAssets.iconsContactPros.svg(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}