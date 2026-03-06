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
        child: SingleChildScrollView(
          child: GetBuilder<CustomerHomeController>(
            init: CustomerHomeController(),
            builder: (controller) => Column(
              children: [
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
                          width: context.width,
                          height: context.height * 0.170,
                          child: Row(
                            children: [
                              Expanded(
                                child: ListView.separated(
                                  itemCount: 5,
                                  shrinkWrap: true,
                                  physics: const BouncingScrollPhysics(),
                                  scrollDirection: Axis.horizontal,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 13.w,
                                  ),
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
                ),

                yHeight(10.spMin),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: AppStrings.categories,
                      textSize: 20.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                    ),
                    yHeight(10..spMin),

                    if (controller.isLoadCategory.value) ...{
                      CategoryShimmer(),
                    } else ...{
                      GridView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 13,
                              mainAxisSpacing: 1,
                              childAspectRatio: .73,
                            ),

                        itemCount: 6,

                        itemBuilder: (context, index) {
                          final data = controller.categoryModel?.data?[index];
                          return InkWell(
                            onTap: () => controller.fetchSubCategories(
                              data?.categoryName,
                            ),
                            child: CategoryItem(
                              categoryName: data?.categoryName ?? "",
                            ),
                          );
                        },
                      ),
                    },

                    yHeight(12.spMin),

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
                            if (controller.activeJobs.isNotEmpty) {
                              Get.toNamed(Routes.CUSTOMER_ACTIVE_JOB_VIEW);
                            } else {
                              Get.snackbar("Active", "No active job found");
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

                    if (controller.isLoadingActiveJobs.value) ...{
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    } else if (controller.activeJobs.isEmpty) ...{
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 30.w),
                        child: Center(
                          child: AppText(
                            text: "No active jobs found",
                            textSize: 14.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w400,
                            color: AppColors.grey6A7282,
                          ),
                        ),
                      ),
                    } else ...{
                      ListView.builder(
                        padding: const EdgeInsets.only(top: 10),
                        itemCount: controller.activeJobs.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return ActiveJobWidget(
                            job: controller.activeJobs[index],
                          );
                        },
                      ),
                    },
                  ],
                ).paddingSymmetric(horizontal: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
