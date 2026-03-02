import 'package:capturepro/app/modules/customer/customer_home/customer_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/util/exports.dart';
import '../../../../../constants/app_colors.dart';
import '../../../widgets/customer_dashboard_header.dart';
import '../../customer_home_widgets/active_job_widget.dart';



class CustomerActiveJobView extends GetView<CustomerHomeController> {
  const CustomerActiveJobView({super.key});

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
              child: CustomerDashboardHeader(isMoreView: false),
            ),
            Expanded(
              child: GetBuilder<CustomerHomeController>(
                builder: (controller) {
                  if (controller.isLoadingActiveJobs.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (controller.activeJobs.isEmpty) {
                    return RefreshIndicator(
                      onRefresh: controller.refreshActiveJobs,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: const [
                          SizedBox(height: 120),
                          Center(child: Text("No Active Jobs Found")),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: controller.refreshActiveJobs,
                    child: ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.only(top: 10),
                      itemCount: controller.activeJobs.length,
                      itemBuilder: (context, index) {
                        final job = controller.activeJobs[index];
                        return ActiveJobWidget(job: job);
                      },
                    ),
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