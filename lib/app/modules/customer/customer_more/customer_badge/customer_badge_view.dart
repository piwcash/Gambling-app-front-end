import 'package:capturepro/app/modules/customer/customer_more/customer_badge/custom_badge_widget/Custom_badge_widget.dart' hide yHeight;
import 'package:capturepro/app/modules/widgets/common_back_app_bar.dart';
import 'package:flutter/material.dart';
import '../../../../common/util/exports.dart';
import '../../../../constants/app_colors.dart';

class CustomerBadgeView extends StatelessWidget {
  const CustomerBadgeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        top: false,

        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonBackAppBar(title: AppStrings.badges),
                yHeight(16.spMin),

                CustomerBadgeWidget(title: AppStrings.coreTrustBadges),
                yHeight(16.spMin),

                CustomerBadgeWidget(title: AppStrings.professionalCredibilityBadges),
                yHeight(16.spMin),

                CustomerBadgeWidget(title: AppStrings.specialQualificationBadges),
                yHeight(16.spMin),

                CustomerBadgeWidget(title: AppStrings.customerReliabilityBadges),
                // Title
              ],
            ),
          ),
        ),
      ),
    );
  }
}
