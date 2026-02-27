import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_widgets/active_job_widget.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_widgets/job_recent_view_tile.dart';
import 'package:capturepro/app/modules/customer/widgets/customer_dashboard_header.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/category_shimmer.dart';
import 'package:capturepro/app/modules/widgets/common_padding_container.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'customer_home_controller.dart';
import 'customer_home_widgets/cagetory_item.dart';

class CustomerHomeView extends GetView<CustomerHomeController> {
  const CustomerHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
      top: false,
      child: GetBuilder<CustomerHomeController>(
        init: CustomerHomeController(),
        builder: (controller) {
          return CustomScrollView(
            slivers: [

              /// HEADER SECTION
              SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.greyF9FAFB,
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(20.r),
                    ),
                  ),
                  child: Column(
                    children: [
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
                      yHeight(13.h),
                      SizedBox(
                        height: context.height * 0.170,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.symmetric(horizontal: 13.w),
                          itemCount: 5,
                          itemBuilder: (_, __) => JobRecentViewTile(),
                          separatorBuilder: (_, __) => xWidth(10.w),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// CATEGORY TITLE
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      yHeight(10),
                      AppText(
                        text: AppStrings.categories,
                        textSize: 20.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                      ),
                      yHeight(10),
                    ],
                  ),
                ),
              ),

              /// CATEGORY GRID
              if (!controller.isLoadCategory.value)
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                          (context, index) {
                        var data = controller.categoryModel?.data?[index];
                        return InkWell(
                          onTap: () => controller.fetchSubCategories(
                            data?.categoryName,
                          ),
                          child: CategoryItem(
                            categoryName: data?.categoryName ?? "",
                          ),
                        );
                      },
                      childCount: 6,
                    ),
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 13,
                      mainAxisSpacing: 10,
                      childAspectRatio: .73,
                    ),
                  ),
                ),

              /// ACTIVE JOB TITLE
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      yHeight(12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text: AppStrings.activeJobs,
                            textSize: 20.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                          ),
                          GestureDetector(
                            onTap: () => Get.toNamed(
                              Routes.CUSTOMER_ACTIVE_JOB_VIEW,
                            ),
                            child: AppText(
                              text: AppStrings.seeAll,
                              textSize: 16.spMin,
                              color: AppColors.yellowA65F00,
                              underline: true,
                            ),
                          ),
                        ],
                      ),
                      AppText(
                        text: AppStrings.ongoingProject,
                        textSize: 12.spMin,
                        color: AppColors.blue4A5565,
                      ),
                      yHeight(10),
                    ],
                  ),
                ),
              ),

              /// ACTIVE JOB LIST
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                        (context, index) {
                      return ActiveJobWidget(
                        job: controller.activeJobs[index],
                      );
                    },
                    childCount: controller.activeJobs.length,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
    );
  }
}
