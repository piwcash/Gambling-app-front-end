import 'package:capturepro/app/common/util/exports.dart';
import 'package:flutter/material.dart';
import '../../../widgets/bid_accept_lisitng_card.dart';
import '../../../widgets/common_back_app_bar.dart';

class ProAcceptBidListView extends StatelessWidget {
  const ProAcceptBidListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonBackAppBar(title: AppStrings.myJobs, showBack: false),
      body: Column(
        children: [
          yHeight(10.h),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              itemCount: 3,
              physics: const AlwaysScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return BidAcceptLisitngCard(
                  title: "New Job",
                  category: "Active",
                  postedBy: "Sarah",
                  budget: "\$500 - \$899",
                  location: "USA",
                  createDate: "",
                  jobID: "",
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
