import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/enums.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_setting_card.dart';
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
          init: ProChatController(),
          builder: (controller) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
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
              // Checking CUSTOMER INTERFACES
              if (Storage.getValue(Constants.role) == Roles.customer.name) ...{
                yHeight(10.h),
                AppText(
                  text: AppStrings.messageRequest,
                  textSize: 18.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blue101828,
                ).paddingSymmetric(horizontal: 15),
                yHeight(10.h),
                SingleChildScrollView(
                  padding: EdgeInsets.all(1),
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (var i = 0; i < 2; i++)
                        CommonMaterialCard(
                          padding: const EdgeInsets.only(
                            left: 15,
                            right: 15,
                            top: 15,
                          ),
                          child: Column(
                            children: [
                              messagesRequest,
                              yHeight(10.h),
                              Row(
                                children: [
                                  Expanded(child: AppAssets.iconsDecline.svg()),
                                  Expanded(
                                    child: AppAssets.iconsAccepted.svg(),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ).paddingSymmetric(horizontal: 15),
                    ],
                  ),
                ),
              },
              yHeight(10.h),
              // Chat listing items
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: 10,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return ChatListItem(
                      imageUrl: AppStrings.userNetworkImg,
                      name: "Christina Wang",
                      lastMessage: "Oh yes, please send your CV/Res...",
                      time: "5min",
                      unreadCount: index == 0 ? 2 : 0,
                      isOnline: true,
                      onTap: () => Get.toNamed(Routes.PRO_CHAT),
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
}
// Message request

var messagesRequest = Row(
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    CustomCacheNetworkImage(
      img: AppStrings.userNetworkImg,
      shape: ImageShape.circle,
      size: 60.w,
    ),
    xWidth(8.w),
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: "David Wilson",
            textSize: 18.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w500,
            color: AppColors.blue101828,
          ),
          yHeight(5.h),
          AppText(
            text:
                "Hi, I saw your kitchen renovation job. I have some questions about the scope.",
            textSize: 14.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w400,
            color: AppColors.blue4A5565,
            maxlines: 2,
            lineHeight: 1.2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ),
  ],
);
