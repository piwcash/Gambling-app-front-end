import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
import 'package:capturepro/app/modules/widgets/recent_chat_request_shimmer.dart';
import 'package:capturepro/app/modules/widgets/recent_chat_shimmer.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../customer/widgets/customer_dashboard_header.dart';
import '../../widgets/custom_cache_network_image_widget.dart';
import 'pro_chat_controller.dart';
import 'pro_chat_widget/pro_recent_chat_list_item.dart';

class ProRecentChatView extends GetView<ProChatController> {
  const ProRecentChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        top: false,
        child: GetBuilder<ProChatController>(
          builder: (controller) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.only(bottom: 10.h),
                decoration: BoxDecoration(
                  color: AppColors.greyF9FAFB,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(20.r),
                  ),
                ),
                child: CustomerDashboardHeader(),
              ),
              yHeight(10.h),
              AppText(
                text: AppStrings.messageRequest,
                textSize: 18.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: AppColors.blue101828,
              ).paddingSymmetric(horizontal: 15),
              yHeight(10.h),
              if (controller.isLoadChatRequestList)
                RecentChatRequestShimmer()
              else if ((controller.recentChatRequestModel?.data?.isEmpty ??
                  true))
                SizedBox(
                  height: 140,
                  child: Center(
                    child: AppText(
                      text: "No chat request",
                      textSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey6A7282,
                    ),
                  ),
                )
              else
                SizedBox(
                  height: 140,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    itemCount:
                        controller.recentChatRequestModel?.data?.length ?? 0,
                    separatorBuilder: (_, _) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      var data =
                          controller.recentChatRequestModel?.data?[index];
                      return SizedBox(
                        width: context.width * .90,
                        child: card(
                          controller: controller,
                          userName: data?.fullName ?? "",
                          profile: data?.photo ?? "",
                          message: data?.message ?? "",
                          roomID: data?.roomID ?? "",
                        ),
                      );
                    },
                  ),
                ),
              yHeight(10.h),
              if (controller.isLoadRecentChat)
                RecentChatShimmer()
              else if ((controller.recentChatModel?.data ?? []).isEmpty)
                Expanded(
                  child: Center(
                    child: AppText(
                      text: "No messages yet",
                      textSize: 14.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey6A7282,
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: controller.recentChatModel?.data?.length ?? 0,
                    itemBuilder: (context, index) {
                      var data = controller.recentChatModel?.data?[index];
                      return ChatListItem(
                        imageUrl: data?.photo ?? "",
                        name: data?.fullName ?? "",
                        lastMessage: data?.message ?? "",
                        time: timeAgoChat(data?.createdAt ?? ""),
                        unreadCount: data?.unreadCount ?? 0,
                        messageType: data?.messageType ?? "",
                        isOnline: true,
                        onTap: () {
                          controller.roomID = data?.roomID ?? "";
                          controller.jointRoomEvent(roomID: data?.roomID);
                          controller.readMessageEvent();
                          Get.toNamed(
                            Routes.PRO_CHAT,
                            parameters: {
                              "userName": data?.fullName ?? "",
                              "profile": data?.photo ?? "",
                              "receiverID": data?.receiverID.toString() ?? "",
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  CommonMaterialCard card({
    required ProChatController controller,
    String? userName,
    String? profile,
    String? message,
    String? roomID,
  }) {
    return CommonMaterialCard(
      elevation: 1,
      padding: const EdgeInsets.fromLTRB(15, 15, 15, 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              CustomCacheNetworkImage(
                img: profile == null || profile.isEmpty
                    ? ""
                    : "${Constants.profilePhotoPathUrl}/$profile",
                shape: ImageShape.circle,
                size: 50.w,
              ),
              xWidth(8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: userName?.capitalize ?? "",
                      textSize: 18.spMin,
                    ),
                    yHeight(5.h),
                    AppText(
                      text: message ?? "",
                      textSize: 14.spMin,
                      maxlines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          yHeight(10.h),
          Row(
            children: [
              Expanded(child: AppAssets.iconsDecline.svg()),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    controller.acceptRoomEvent(roomID: roomID);
                    controller.rentChatEvent();
                    controller.update();
                  },
                  child: AppAssets.iconsAccepted.svg(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
