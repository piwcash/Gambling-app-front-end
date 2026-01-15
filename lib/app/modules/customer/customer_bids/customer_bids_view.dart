import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/customer/widgets/customer_dashboard_header.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'customer_bids_controller.dart';

class CustomerBidsView extends GetView<CustomerBidsController> {
  const CustomerBidsView({super.key});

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
              child: CustomerDashboardHeader(),
            ),
          ],
        ),
      ),
    );
  }
}
