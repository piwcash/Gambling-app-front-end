import 'package:capturepro/app/common/util/exports.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/bid_accept_lisitng_card.dart';
import '../../../widgets/common_back_app_bar.dart';
import '../pro_bids_controller.dart';

class ProAcceptBidListView extends GetView<ProBidsController> {
  const ProAcceptBidListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.myJobs, showBack: false),
      body: GetBuilder<ProBidsController>(
        init: ProBidsController(),
        builder: (controller) => Column(
          children: [
            yHeight(10.h),
            if (controller.myJobListModel?.data?.isEmpty ?? true)
              Expanded(
                child: Center(
                  child: AppText(
                    text: "No my job listing",
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              )
            else
              Expanded(
                child: RefreshIndicator(
                  onRefresh: controller.myJobLisingCall,
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    itemCount: controller.myJobListModel!.data!.length,
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final job = controller.myJobListModel!.data![index];
                      return BidAcceptLisitngCard(
                        title: job.title?.capitalize ?? "",
                        status: job.status.toString(),
                        postedBy: "Sarah",
                        budget:
                            "\$${job.minAmount ?? 0} - \$${job.maxAmount ?? 0}",
                        location: job.location ?? "",
                        createDate: job.createdAt ?? "",
                        jobID: job.id.toString(),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
