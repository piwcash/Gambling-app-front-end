import 'package:capturepro/app/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/util/exports.dart';
import '../community_controller.dart';
import '../../widgets/app_text.dart';

class CostGuideContent extends GetView<CommunityController> {
  const CostGuideContent({super.key});

  @override
  Widget build(BuildContext context) {
    final data = controller.communityGuidelines;

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Community Guidelines Header
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.greyE5E7EB),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 28.r,
                  backgroundColor: AppColors.greyE5E7EB.withOpacity(0.1),
                  child:
                  AppAssets.iconsUser.svg(color: AppColors.grey6A7282),
                ),
                SizedBox(height: 12.h),
                AppText(
                  text: data['title'],
                  fontWeight: FontWeight.w600,
                  textSize: 16.spMin,
                ),
                SizedBox(height: 6.h),
                AppText(
                  text: data['subtitle'],
                  textAlign: TextAlign.center,
                  color: AppColors.grey6A7282,
                ),
              ],
            ),
          ),

          SizedBox(height: 16.h),

          /// Strictly Prohibited
          _infoCard(
            title: 'Strictly Prohibited',
            icon: AppAssets.iconsMilestoneCheck.svg(),
            color: Colors.red,
            items: data['strictlyProhibited'],
            isProhibited: true,
          ),
          SizedBox(height: 16.h),

          /// Encouraged Behavior

          _infoCard(
            title: 'Encouraged Behavior',
            icon: AppAssets.iconsMilestoneCheck.svg(),
            color: Colors.green,
            items: data['encouraged'],
            isProhibited: false,
          ),

          SizedBox(height: 16.h),

          /// Auto Moderation
          _autoModerationCard(data['autoModeration']),
        ],
      ),
    );
  }

  Widget _infoCard({
    required String title,
    required Widget icon,
    required Color color,
    required List items,
    required bool isProhibited,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: color.withOpacity(0.06),
        border: Border.all(
          color: color.withOpacity(0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              isProhibited
                  ? AppAssets.iconsMilestoneCheck.svg()
                  : Icon(Icons.check, color: color),
              SizedBox(width: 8.w),
              AppText(
                text: title,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ...items.map(
                (e) => Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    isProhibited ? Icons.close : Icons.check,
                    size: 18,
                    color: color,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          text: e['title'],
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(height: 2.h),
                        AppText(
                          text: e['description'],
                          textSize: 12.spMin,
                          color: AppColors.grey6A7282,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _autoModerationCard(List<String> items) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: Colors.orange.withOpacity(0.08),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.smart_toy_outlined, color: Colors.orange),
              SizedBox(width: 8.w),
              AppText(
                text: 'Auto-Moderation Active',
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: items
                .map(
                  (e) => Chip(
                label: Text(e),
                backgroundColor: Colors.orange.withOpacity(0.15),
              ),
            )
                .toList(),
          ),
          SizedBox(height: 12.h),
          AppText(
            text:
            'First violation: Warning · Repeated violations: Temporary suspension · Serious violations: Permanent ban',
            textSize: 12.spMin,
            color: AppColors.grey6A7282,
          ),
        ],
      ),
    );
  }
}