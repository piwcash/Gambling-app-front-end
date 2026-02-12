import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/customer/customer_more/subscription_plan/subscription_plan_widget/subscription_widget.dart';
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:flutter/material.dart';

class SubscriptionPlanView extends StatelessWidget {
  const SubscriptionPlanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            children: [
              CommonBackAppBar(title: AppStrings.Subscription),
              SubscriptionWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
