import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/customer/customer_home/widgets/job_recent_view_tile.dart';
import 'package:capturepro/app/modules/customer/widgets/customer_dashboard_header.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_padding_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'customer_home_controller.dart';

class CustomerHomeView extends GetView<CustomerHomeController> {
  const CustomerHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.only(bottom: 10.h),
              decoration: BoxDecoration(
                color: AppColors.greyF9FAFB,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(20.r),
                ),
              ),
              child: Column(
                children: [
                  // Header
                  CustomerDashboardHeader(),

                  yHeight(10.h),

                  CommonPaddingContainer(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: AppText(
                        text: AppStrings.houseCleanersViewRecently,
                        textSize: 18.spMin,
                      ),
                    ),
                  ),

                  yHeight(20.h),

                  // Recently job viewed
                  SizedBox(
                    width: context.width,
                    height: context.height * 0.2,
                    child: Row(
                      children: [
                        Expanded(
                          child: ListView.separated(
                            itemCount: 5,
                            shrinkWrap: true,
                            physics: BouncingScrollPhysics(),
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            itemBuilder: (context, index) {
                              return JobRecentViewTile();
                            },
                            separatorBuilder: (context, index) {
                              return xWidth(10.w);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
