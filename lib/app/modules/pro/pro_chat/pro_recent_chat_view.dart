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
import '../../widgets/common_chat_searchbar.dart';
import '../../widgets/custom_cache_network_image_widget.dart';
import 'pro_chat_controller.dart';
import 'pro_chat_widget/pro_recent_chat_list_item.dart';

class ProRecentChatView extends StatefulWidget {
  const ProRecentChatView({super.key});

  @override
  State<ProRecentChatView> createState() => _ProRecentChatViewState();
}

class _ProRecentChatViewState extends State<ProRecentChatView> {
  final ProChatController controller = Get.find<ProChatController>();

  @override
  void initState() {
    super.initState();
    controller.rentChatEvent();
    controller.unReadMessageEvent();
  }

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
                child: CommonChatSearchbar(),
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
                SizedBox()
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
                          userName: data?.fullName?.toString() ?? "",
                          profile: data?.photo?.toString() ?? "",
                          message: data?.message?.toString() ?? "",
                          roomID: data?.roomID?.toString() ?? "",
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
                  child: RefreshIndicator(
                    color: AppColors.black,
                    onRefresh: () async {
                      controller.rentChatEvent();
                      controller.recentChatRequestListEvent();
                    },
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: controller.recentChatModel?.data?.length ?? 0,
                      itemBuilder: (context, index) {
                        var data = controller.recentChatModel?.data?[index];
                        return ChatListItem(
                          imageUrl: data?.photo?.toString() ?? "",
                          name: data?.fullName?.toString() ?? "Not update",
                          lastMessage: data?.message?.toString() ?? "",
                          time: timeAgoChat(data?.createdAt?.toString() ?? ""),
                          unreadCount: (data?.unreadCount ?? 0).toString(),
                          messageType: data?.messageType?.toString() ?? "",
                          isOnline: true,
                          onTap: () {
                            controller.roomID = data?.roomID ?? "";
                            controller.jointRoomEvent(roomID: data?.roomID);
                            controller.readMessageEvent();
                            Get.toNamed(
                              Routes.PRO_CHAT,
                              parameters: {
                                "userName":
                                    data?.fullName?.toString() ?? "Not update",
                                "profile": data?.photo?.toString() ?? "",
                                "receiverID":
                                    data?.receiverID?.toString() ?? "",
                              },
                            );
                          },
                        );
                      },
                    ),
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
                      text: userName?.capitalize ?? "Not update",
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
