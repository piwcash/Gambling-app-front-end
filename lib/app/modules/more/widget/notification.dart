import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class NotificationView extends StatelessWidget {
  final List<NotificationItemModel> notifications;

  const NotificationView({
    super.key,
    this.notifications = defaultNotifications,
  });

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
                child: ListView.separated(
                  padding: EdgeInsets.only(bottom: 32.h),
                  itemBuilder: (context, index) {
                    return _NotificationCard(item: notifications[index]);
                  },
                  separatorBuilder: (context, index) => yHeight(12.h),
                  itemCount: notifications.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NotificationItemModel {
  final String icon;
  final String title;
  final String description;
  final String time;

  const NotificationItemModel({
    required this.icon,
    required this.title,
    required this.description,
    required this.time,
  });
}

class _NotificationCard extends StatelessWidget {
  final NotificationItemModel item;

  const _NotificationCard({required this.item});

  @override
  Widget build(BuildContext context) {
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
          item.icon.png(width: 42.w, height: 42.w, fit: BoxFit.contain),
          xWidth(5.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: item.title,
                  color: AppColors.whiteFCFDFD,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppStrings.fontFamilyManrope,
                  maxlines: 1,
                ),
                yHeight(3.h),
                AppText(
                  text: item.description,
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppStrings.fontFamilyManrope,
                  lineHeight: 1.22,
                  maxlines: 2,
                ),
                yHeight(3.h),
                AppText(
                  text: item.time,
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
}

const List<NotificationItemModel> defaultNotifications = [
  NotificationItemModel(
    icon: AppAssets.imagesVoteSuccess,
    title: 'Vote Successful!',
    description: 'Your vote for Erling Haaland has been recorded successfully.',
    time: '2m ago',
  ),
  NotificationItemModel(
    icon: AppAssets.imagesPaymentSuccess,
    title: 'Payment Successful',
    description: 'Your payment of \$5.00 for 25 votes was successful.',
    time: '10m ago',
  ),
  NotificationItemModel(
    icon: AppAssets.imagesVoteBalanceUpdate,
    title: 'Vote Balance Updated',
    description: '25 votes have been added to your account.',
    time: '10m ago',
  ),
  NotificationItemModel(
    icon: AppAssets.imagesMatchReminder,
    title: 'Match Reminder',
    description: 'Manchester City vs Real Madrid starts in 2 hours.',
    time: 'Yesterday, 6:00 PM',
  ),
  NotificationItemModel(
    icon: AppAssets.imagesSpecialGift,
    title: 'Special Offer',
    description: 'Get 10% off on your next vote pack. Limited time only!',
    time: 'May 01, 2028, 6:00 PM',
  ),
];
