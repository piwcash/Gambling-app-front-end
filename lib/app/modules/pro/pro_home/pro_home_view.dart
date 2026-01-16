import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/customer/widgets/customer_dashboard_header.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/utils.dart';

import 'pro_home_widget/job_available_widget.dart';

class ProHomeView extends StatelessWidget {
  const ProHomeView({super.key});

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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomerDashboardHeader(),
                  yHeight(10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        text: AppStrings.availableJob,
                        textSize: 20.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                      ),
                      AppText(
                        text: AppStrings.seeAll,
                        textSize: 16.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w500,
                        color: AppColors.yellowA65F00,
                        underline: true,
                        underlineColor: AppColors.yellowA65F00,
                      ),
                    ],
                  ).paddingSymmetric(horizontal: 20.w),
                  yHeight(5.h),
                  AppText(
                    text: AppStrings.matchYourExpert,
                    textSize: 13.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    color: AppColors.darkBlue,
                  ).paddingSymmetric(horizontal: 20.w),
                ],
              ),
            ),
            yHeight(15.h),
            // Available Job Listing (Scrollable)
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                itemCount: 5,
                physics: const AlwaysScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return JobAvailableWidget(
                    title: "Plumbing Repair",
                    category: "Plumbing",
                    postedBy: "Sarah",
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
