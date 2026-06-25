import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/models/notification_list_model.dart';
import 'package:sportbetting/app/modules/more/screen/more_controller.dart';

class NotificationView extends GetView<MoreController> {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              yHeight(10.h),
              const CommonHeader(title: 'Notifications'),
              yHeight(15.h),
              Expanded(
                child: GetBuilder<MoreController>(
                  builder: (controller) {
                    final notifications =
                        controller.notificationListModel?.data ?? [];

                    if (notifications.isEmpty) {
                      return Center(
                        child: AppText(
                          text: 'No notifications available',
                          color: AppColors.grey929292,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppStrings.fontFamilyManrope,
                        ),
                      );
                    }

                    return ListView.separated(
                      padding: EdgeInsets.only(bottom: 32.h),
                      itemBuilder: (context, index) {
                        return _NotificationCard(item: notifications[index]);
                      },
                      separatorBuilder: (context, index) => yHeight(12.h),
                      itemCount: notifications.length,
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

class _NotificationCard extends StatelessWidget {
  final Data item;

  const _NotificationCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final title = item.title?.trim() ?? '';
    final message = item.message?.trim() ?? '';
    final createdAt = item.createdAt?.trim() ?? '';

    return Container(
      constraints: BoxConstraints(minHeight: 81.h),
      padding: EdgeInsets.fromLTRB(12.w, 14.h, 12.w, 12.h),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.07)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _notificationIcon(
            item.type,
          ).png(width: 42.w, height: 42.w, fit: BoxFit.contain),
          xWidth(5.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: title.isEmpty ? 'Notification' : title,
                  color: AppColors.whiteFCFDFD,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppStrings.fontFamilyManrope,
                  maxlines: 1,
                ),
                yHeight(3.h),
                AppText(
                  text: message.isEmpty
                      ? 'No message available'
                      : message.capitalize.toString(),
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppStrings.fontFamilyManrope,
                  lineHeight: 1.22,
                  maxlines: 2,
                ),
                yHeight(3.h),
                AppText(
                  text: createdAt.isEmpty
                      ? 'Date not available'
                      : timeAgoChat(createdAt),
                  color: AppColors.grey929292,
                  textSize: 12.spMin,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppStrings.fontFamilyManrope,
                  maxlines: 1,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _notificationIcon(String? type) {
    switch (type?.trim().toLowerCase()) {
      case 'payment':
        return AppAssets.imagesPaymentSuccess;
      case 'balance':
      case 'vote_balance':
        return AppAssets.imagesVoteBalanceUpdate;
      case 'match':
      case 'reminder':
        return AppAssets.imagesMatchReminder;
      case 'offer':
      case 'gift':
        return AppAssets.imagesSpecialGift;
      default:
        return AppAssets.imagesVoteSuccess;
    }
  }
}
