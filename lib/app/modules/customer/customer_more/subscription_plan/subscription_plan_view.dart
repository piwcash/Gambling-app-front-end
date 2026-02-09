import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/customer/customer_more/subscription_plan/subscription_plan_widget/subscription_widget.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/app_colors.dart';
import 'subscription_plan_controller.dart';
import 'subscription_plan_binding.dart';

class SubscriptionPlanView extends GetView<SubscriptionPlanController> {
  const SubscriptionPlanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body:SafeArea(
        top: false,
          child: Column(
        children: [
          CommonBackAppBar(title: AppStrings.Subscription),
         SubscriptionWidget()
         ]

      )

      ) );
  }
}
