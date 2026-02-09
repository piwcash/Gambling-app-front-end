import 'package:capturepro/app/modules/customer/customer_home/customer_home_screen/customer_active_job/customer_active_job_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../../common/util/exports.dart';
import '../../../../../constants/app_colors.dart';
import '../../../../widgets/app_text.dart';
import '../../../widgets/customer_dashboard_header.dart';
import '../../customer_home_widgets/active_job_widget.dart';

class CustomerActiveJobView extends GetView<CustomerActiveJobController> {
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
              child: ListView.builder(
                padding: EdgeInsets.only(top: 10),
                itemCount: 5,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return ActiveJobWidget(
                    title: "Plumbing Repair",
                    category: "Awaiting Quotes",
                    description:
                        "Fixed leaking kitchen sink and replace faucet",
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
