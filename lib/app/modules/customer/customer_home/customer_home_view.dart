import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_widgets/active_job_widget.dart';
import 'package:capturepro/app/modules/customer/customer_home/customer_home_widgets/job_recent_view_tile.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/category_shimmer.dart';
import 'package:capturepro/app/modules/widgets/common_padding_container.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/customer_dashboard_header.dart';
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
        child: RefreshIndicator(
          color: AppColors.black,
          onRefresh: () async {
            await controller.fetchRecentJobs();
          },
          child: SingleChildScrollView(
            child: GetBuilder<CustomerHomeController>(
              init: CustomerHomeController(),
              builder: (controller) => Column(
                children: [
                  // ==================== HEADER SECTION ====================
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.greyF9FAFB,
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(20.r),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Column(
                        children: [
                          CustomerDashboardHeader(),

                          // ==================== RECENT JOBS SECTION ====================
                          if (controller.hasRecentJobs) ...{
                            yHeight(10.h),
                            CommonPaddingContainer(
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: AppText(
                                  text: AppStrings.prosRecentlyView,
                                  textSize: 18.spMin,
                                ),
                              ),
                            ),
                            yHeight(13.h),
                            SizedBox(
                              width: context.width,
                              height: context.height * 0.170,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: ListView.separated(
                                      itemCount: controller.recentJobs.length,
                                      shrinkWrap: true,
                                      physics: const BouncingScrollPhysics(),
                                      scrollDirection: Axis.horizontal,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 13.w,
                                      ),
                                      itemBuilder: (context, index) {
                                        return JobRecentViewTile(
                                          recentJob:
                                              controller.recentJobs[index],
                                        );
                                      },
                                      separatorBuilder: (context, index) {
                                        return xWidth(10.w);
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          },
                        ],
                      ),
                    ),
                  ),

                  yHeight(10.spMin),
                  // ==================== CATEGORIES & ACTIVE JOBS SECTION ====================
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ==================== CATEGORIES HEADER ====================
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text: AppStrings.categories,
                            textSize: 20.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                          ),
                          GestureDetector(
                            onTap: () {
                              if (controller.hasCategories) {
                                Get.toNamed(Routes.CUSTOMER_CATEGORY_VIEW);
                              } else {
                                Get.snackbar(
                                  "No Categories",
                                  "No categories available",
                                );
                              }
                            },
                            child: AppText(
                              text: AppStrings.seeAll,
                              textSize: 16.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                              color: AppColors.yellowA65F00,
                              underline: true,
                              underlineColor: AppColors.yellowA65F00,
                            ),
                          ),
                        ],
                      ),
                      yHeight(10.spMin),

                      // ==================== CATEGORIES GRID ====================
                      Obx(() {
                        if (controller.isLoadCategory.value) {
                          return CategoryShimmer();
                        }

                        if (!controller.hasCategories) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 20.h),
                              child: AppText(
                                text: "No categories available",
                                textSize: 14,
                                color: AppColors.blue4A5565,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          );
                        }

                        return GridView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 13,
                                mainAxisSpacing: 13,
                                childAspectRatio: .73,
                              ),
                          itemCount: controller.homeDisplayCategories.length,
                          itemBuilder: (context, index) {
                            final data =
                                controller.homeDisplayCategories[index];
                            return InkWell(
                              onTap: () => controller.fetchSubCategories(
                                data.categoryName,
                              ),
                              child: CategoryItem(
                                categoryName: data.categoryName ?? "",
                                image: data.categoryPhoto ?? "",
                              ),
                            );
                          },
                        );
                      }),

                      yHeight(12.spMin),

                      // ==================== ACTIVE JOBS HEADER ====================
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text: AppStrings.activeJobs,
                            textSize: 20.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                          ),
                          GestureDetector(
                            onTap: () {
                              if (controller.hasActiveJobs) {
                                Get.toNamed(Routes.CUSTOMER_ACTIVE_JOB_VIEW);
                              } else {
                                Get.snackbar(
                                  "Active Jobs",
                                  "No active jobs found",
                                );
                              }
                            },
                            child: AppText(
                              text: AppStrings.seeAll,
                              textSize: 16.spMin,
                              fontFamily: AppStrings.fontFamilyRocGrotesk,
                              fontWeight: FontWeight.w500,
                              color: AppColors.yellowA65F00,
                              underline: true,
                              underlineColor: AppColors.yellowA65F00,
                            ),
                          ),
                        ],
                      ),
                      AppText(
                        text: AppStrings.ongoingProject,
                        textSize: 12.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w400,
                        color: AppColors.blue4A5565,
                        lineHeight: 1.2,
                      ),

                      // ==================== ACTIVE JOBS LIST ====================
                      Obx(() {
                        if (controller.isLoadingActiveJobs.value) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 24),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }

                        if (!controller.hasActiveJobs) {
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 24.h),
                            child: Center(
                              child: AppText(
                                text: "No active jobs available",
                                textSize: 14,
                                color: AppColors.blue4A5565,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          );
                        }

                        return ListView.builder(
                          padding: const EdgeInsets.only(top: 10),
                          itemCount: controller.homeDisplayActiveJobs.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return ActiveJobWidget(
                              job: controller.homeDisplayActiveJobs[index],
                            );
                          },
                        );
                      }),
                    ],
                  ).paddingSymmetric(horizontal: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
