import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/load_available_job_shimmer.dart';
import '../../widgets/pro_available_job_hearder.dart';
import 'pro_home_controller.dart';
import 'pro_home_screen/job_available_view.dart';

class ProHomeView extends GetView<ProHomeController> {
  const ProHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        top: false,
        child: GetBuilder<ProHomeController>(
          builder: (controller) {
            final filteredJobs = controller.filteredAvailableJobs;
            return Column(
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProAvailableJobHearder(),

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
                Expanded(
                  child: controller.isLoadJob
                      ? LoadAvailableJobShimmer()
                      : RefreshIndicator(
                          color: AppColors.black,
                          onRefresh: controller.getAvailableJobCall,
                          child: filteredJobs.isEmpty
                              ? ListView(
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  children: [emptyJob()],
                                )
                              : ListView.builder(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20.w,
                                  ),
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  itemCount: filteredJobs.length,
                                  itemBuilder: (context, index) {
                                    var data = filteredJobs[index];
                                    return JobAvailableWidget(
                                      title: data.title?.capitalize ?? "",
                                      category: data.category ?? "",
                                      postedBy: data.user?.fullName ?? "",
                                      budget:
                                          "\$${data.minAmount ?? 0} - \$${data.maxAmount ?? 0}",
                                      location: data.location,
                                      createDate: data.createdAt,
                                      jobID: data.id?.toString(),
                                    );
                                  },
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

  Widget emptyJob() {
    return SizedBox(
      height: Get.height * 0.45,
      child: Center(
        child: AppText(
          text: "No jobs available",
          textSize: 14.spMin,
          fontFamily: AppStrings.fontFamilyRocGrotesk,
          fontWeight: FontWeight.w400,
          color: AppColors.grey6A7282,
        ),
      ),
    );
  }
}
