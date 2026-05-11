import 'package:capturepro/app/common/storage/get_storage.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/pro/pro_setting/pro_setting_screen/pro_community/pro_community_widget/pro_community_cost_guide_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../common/util/exports.dart';
import '../pro_community_controller.dart';

class ProCostGuideContent extends GetView<ProCommunityController> {
  const ProCostGuideContent({super.key});

  @override
  Widget build(BuildContext context) {
    final data = controller.communityGuidelines;

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Community Guidelines Header
          ProGuidelinesHeaderCard(
            title: data['title'],
            subtitle: data['subtitle'],
            userImage: UserStorage.getUser()?.data?.photo ?? "",
          ),
          SizedBox(height: 14.h),

          /// Strictly Prohibited (red tinted)
          RulesCard(
            title: 'Strictly Prohibited',
            toneColor: const Color(0xFFE24646),
            icon: AppAssets.iconsShieldAlert.svg(),
            headerNote:
                'The following actions will result in warnings or account suspension:',
            items: _mapToRuleItems(data['strictlyProhibited']),
            bulletType: BulletType.cross,
          ),
          SizedBox(height: 12.h),

          /// Encouraged Behavior (green tinted)
          RulesCard(
            title: 'Encouraged Behavior',
            toneColor: const Color(0xFF1E9E62),
            icon: AppAssets.iconsHeart.svg(),
            headerNote: 'Help make the community better by:',
            items: _mapToRuleItems(data['encouraged']),
            bulletType: BulletType.check,
          ),
          SizedBox(height: 12.h),

          /// Auto-Moderation
          AutoModerationCard(
            items: (data['autoModeration'] as List)
                .map((e) => e.toString())
                .toList(),
          ),
          SizedBox(height: 12.h),

          /// Why These Rules Matter
          const WhyRulesMatterCard(
            title: 'Why These Rules Matter',
            paragraphs: [
              'For Homeowners:\nPayment protection, verified pros, dispute resolution, and quality outcomes.',
              'For Pros:\nSecure payments, milestone protection, reputation building, and credibility.',
              'For Everyone:\nTrust, transparency, and a professional environment for construction decisions.',
            ],
          ),
          SizedBox(height: 12.h),

          /// Report Violations
          const ReportViolationsCard(),
          SizedBox(height: 12.h),

          /// Cost Transparency Policy
          const CostTransparencyCard(),
          SizedBox(height: 18.h),
        ],
      ),
    );
  }

  List<RuleItem> _mapToRuleItems(List items) {
    return items
        .map<RuleItem>(
          (e) => RuleItem(
            title: (e['title'] ?? '').toString(),
            description: (e['description'] ?? '').toString(),
          ),
        )
        .toList();
  }
}
