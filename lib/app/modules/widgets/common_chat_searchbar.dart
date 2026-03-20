import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/storage/get_storage.dart';
import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/common_notification/pro_notification_controller.dart';
import 'package:capturepro/app/modules/pro/pro_chat/pro_chat_controller.dart';
import 'package:capturepro/app/modules/widgets/common_padding_container.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:capturepro/app/modules/widgets/custom_text_field.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonChatSearchbar extends StatelessWidget {
  final bool isMoreView;

  const CommonChatSearchbar({super.key, this.isMoreView = false});

  @override
  Widget build(BuildContext context) {
    final chatController = Get.find<ProChatController>();
    return SafeArea(
      child: CommonPaddingContainer(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppAssets.logoAppLogo2.png(width: context.width * 0.25),
                Row(
                  children: [
                    GetBuilder<ProNotificationController>(
                      builder: (notificationController) {
                        int unreadCount =
                            notificationController
                                .notificationListModel
                                ?.unreadNotificationCount ??
                            0;
                        return InkWell(
                          onTap: () => Get.toNamed(Routes.PRO_NOTIFICATION),
                          child: unreadCount == 0
                              ? AppAssets.iconsNoNotification.svg(width: 22.w)
                              : AppAssets.iconsBell.svg(width: 22.w),
                        );
                      },
                    ),
                    xWidth(10.w),
                    InkWell(
                      onTap: () => Get.toNamed(Routes.FILTER),
                      child: AppAssets.iconsFilter.svg(width: 22.w),
                    ),
                    if (!isMoreView) ...{
                      xWidth(10.w),

                      // Profile
                      CustomCacheNetworkImage(
                        img:
                            (UserStorage.getUser()?.data?.photo?.isNotEmpty ??
                                false)
                            ? "${Constants.profilePhotoPathUrl}/${UserStorage.getUser()?.data?.photo}"
                            : "",
                        shape: ImageShape.circle,
                        size: 30.w,
                      ),
                    },
                  ],
                ),
              ],
            ),

            if (!isMoreView) ...{
              yHeight(15.h),
              // Search field
              CustomTextFieldWidget(
                controller: chatController.chatSearchText,
                hintText: AppStrings.whatDoYouNeedHelp,
                prefixIcon: AppAssets.iconsMagnifyingGlass.svg(),
                padding: EdgeInsets.zero,
                borderRadius: BorderRadius.circular(50.r),
                onChanged: (value) {
                  chatController.onSearchChanged(value);
                },
              ),
            },
          ],
        ),
      ),
    );
  }
}
