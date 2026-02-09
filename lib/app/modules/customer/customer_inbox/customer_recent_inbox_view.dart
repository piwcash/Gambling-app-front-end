import 'package:capturepro/app/common/util/exports.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../widgets/customer_dashboard_header.dart';
import 'customer_inbox_controller.dart';
import 'customer_inbox_widgets/customer_recent_inbox_list_item.dart';

class CustomerRecentInboxView extends GetView<CustomerInboxController> {
  const CustomerRecentInboxView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        top: false,
        child: Column(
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

            // Chat listing items
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: 10,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return CustomerChatListItem(
                    imageUrl: AppStrings.userNetworkImg,
                    name: "Christina Wang",
                    lastMessage: "Oh yes, please send your CV/Res...",
                    time: "5min",
                    unreadCount: index == 0 ? 2 : 0,
                    isOnline: true,
                    onTap: () => Get.toNamed(Routes.CUSTOMER_INBOX),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
