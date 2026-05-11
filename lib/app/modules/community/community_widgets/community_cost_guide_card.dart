// ignore_for_file: unused_element_parameter

import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/modules/widgets/custom_cache_network_image_widget.dart';
import 'package:flutter/material.dart';

import '../../../common/util/exports.dart';
import '../../../constants/app_assets.dart';
import '../../widgets/app_text.dart';

// -------------------------
// Data Models
// -------------------------
class RuleItem {
  final String title;
  final String description;

  const RuleItem({required this.title, this.description = ''});
}

enum BulletType { check, cross }

// UserStorage.getUser()?.data?.id
// -------------------------
// Header Card
// -------------------------
class GuidelinesHeaderCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? icon;
  final String? userImage;

  const GuidelinesHeaderCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.userImage,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.greyE5E7EB),
      ),
      child: Column(
        children: [
          icon ??
              CustomCacheNetworkImage(
                img: "${Constants.profilePhotoPathUrl}/${userImage ?? ""}",
                height: 65,
                width: 65,
                borderRadius: 40,
              ),
          SizedBox(height: 12.h),
          AppText(text: title, fontWeight: FontWeight.w600, textSize: 16.spMin),
          SizedBox(height: 6.h),
          AppText(
            text: subtitle,
            textAlign: TextAlign.center,
            textSize: 12.spMin,
            color: AppColors.grey6A7282,
          ),
        ],
      ),
    );
  }
}

// -------------------------
// Rules Card (Prohibited/Encouraged)
// -------------------------
class RulesCard extends StatelessWidget {
  final String title;
  final Color toneColor;
  final Widget icon; // Changed to Widget for custom icons
  final String headerNote;
  final List<RuleItem> items;
  final BulletType bulletType;

  const RulesCard({
    super.key,
    required this.title,
    required this.toneColor,
    required this.icon,
    required this.headerNote,
    required this.items,
    required this.bulletType,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: toneColor.withValues(alpha: 0.08),
        border: Border.all(color: toneColor.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _SectionIcon(backgroundColor: AppColors.transparent, icon: icon),
              SizedBox(width: 3.w),
              AppText(
                text: title,
                fontWeight: FontWeight.w700,
                color: toneColor,
              ),
            ],
          ),
          SizedBox(height: 10.h),
          AppText(
            text: headerNote,
            textSize: 12.spMin,
            color: toneColor.withValues(alpha: .95),
          ),
          SizedBox(height: 12.h),
          ...items.map(
            (item) => Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _BulletIcon(type: bulletType, color: toneColor),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          text: item.title,
                          fontWeight: FontWeight.w600,
                          textSize: 13.spMin,
                          color: toneColor.withValues(alpha: 0.95),
                        ),
                        if (item.description.trim().isNotEmpty) ...[
                          SizedBox(height: 2.h),
                          AppText(
                            text: item.description,
                            textSize: 12.spMin,
                            color: toneColor.withValues(alpha: 0.95),
                          ),
                        ],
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
}

// -------------------------
// Auto Moderation Card
// -------------------------
class AutoModerationCard extends StatelessWidget {
  final List<String> items;
  final Color toneColor;
  final Widget? icon; // Custom icon support

  const AutoModerationCard({
    super.key,
    required this.items,
    this.toneColor = const Color(0xFFFEFCE8),
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: toneColor,
        border: Border.all(color: toneColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _SectionIcon(
                backgroundColor: toneColor,
                icon:
                    icon ??
                    AppAssets.iconsInfo.svg(
                      width: 18,
                      height: 18,
                      color: AppColors.grey894B00,
                    ),
              ),
              SizedBox(width: 3.w),
              AppText(
                text: 'Auto-Moderation Active',
                fontWeight: FontWeight.w700,
                color: AppColors.grey894B00,
              ),
            ],
          ),
          SizedBox(height: 6.h),
          AppText(
            text: 'Our system automatically detects and flags:',
            textSize: 12.spMin,
            color: AppColors.grey894B00,
          ),
          SizedBox(height: 10.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: items
                .map(
                  (e) => Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 7.h,
                    ),
                    decoration: BoxDecoration(
                      color: toneColor.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.grey894B00),
                    ),
                    child: AppText(
                      text: e,
                      textSize: 11.5.spMin,
                      fontWeight: FontWeight.w500,
                      color: AppColors.grey894B00,
                    ),
                  ),
                )
                .toList(),
          ),
          SizedBox(height: 10.h),
          AppText(
            text:
                'First violation: Warning · Repeated violations: Temporary suspension · Serious violations: Permanent ban',
            textSize: 11.5.spMin,
            color: AppColors.grey6A7282,
          ),
        ],
      ),
    );
  }
}

// -------------------------
// Why These Rules Matter Card
// -------------------------
class WhyRulesMatterCard extends StatelessWidget {
  final String title;
  final List<String> paragraphs;
  final Color toneColor;
  final Widget? icon;

  const WhyRulesMatterCard({
    super.key,
    required this.title,
    required this.paragraphs,
    this.toneColor = const Color(0xFF2F6BFF),
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: toneColor.withValues(alpha: 0.18),
        border: Border.all(color: toneColor.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _SectionIcon(
                backgroundColor: AppColors.transparent,
                icon:
                    icon ?? AppAssets.iconsLightbulb.png(width: 18, height: 18),
              ),
              SizedBox(width: 3.w),
              AppText(
                text: title,
                fontWeight: FontWeight.w600,
                color: toneColor,
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ...paragraphs.map(
            (p) => Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: AppText(
                text: p,
                textSize: 12.spMin,
                color: toneColor.withValues(alpha: 0.95),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// -------------------------
// Report Violations Card
// -------------------------
class ReportViolationsCard extends StatelessWidget {
  final Widget? icon;

  const ReportViolationsCard({super.key, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.greyE5E7EB),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _SectionIcon(
                backgroundColor: AppColors.transparent,
                icon: icon ?? AppAssets.iconsRedflag.png(width: 18, height: 18),
              ),
              SizedBox(width: 3.w),
              AppText(
                text: 'Report Violations',
                fontWeight: FontWeight.w700,
                color: AppColors.grey6A7282,
              ),
            ],
          ),
          SizedBox(height: 10.h),
          AppText(
            text:
                'See something that violates our guidelines? Help us keep the community safe.',
            textSize: 12.spMin,
            color: AppColors.grey6A7282,
          ),
          SizedBox(height: 10.h),
          const _StepItem(text: 'Tap the "⋯" menu on any post'),
          const _StepItem(text: 'Select "Report"'),
          const _StepItem(text: 'Choose violation type'),
          const _StepItem(text: 'Our team reviews within 24 hours'),
        ],
      ),
    );
  }
}

// -------------------------
// Cost Transparency Card
// -------------------------
class CostTransparencyCard extends StatelessWidget {
  final Color toneColor;
  final Widget? icon;

  const CostTransparencyCard({
    super.key,
    this.toneColor = const Color(0xFF8B5CF6),
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: toneColor.withValues(alpha: 0.10),
        border: Border.all(color: toneColor.withValues(alpha: 0.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _SectionIcon(
                backgroundColor: AppColors.transparent,
                icon:
                    icon ?? AppAssets.iconsMoneybag.png(width: 18, height: 18),
              ),
              SizedBox(width: 3.w),
              AppText(
                text: 'Cost Transparency Policy',
                fontWeight: FontWeight.w700,
                color: toneColor,
              ),
            ],
          ),
          SizedBox(height: 10.h),
          AppText(
            text:
                'Sharing pricing information is encouraged to help homeowners:',
            textSize: 12.spMin,
            color: AppColors.grey6A7282,
          ),
          SizedBox(height: 10.h),
          const _PolicyLine(
            isGood: true,
            text: 'You can share price ranges (e.g., "\$25k–\$35k")',
          ),
          const _PolicyLine(
            isGood: true,
            text: 'You can share approximate cost per sq ft',
          ),
          const _PolicyLine(
            isGood: true,
            text: 'You can share typical project timelines',
          ),
          const _PolicyLine(
            isGood: false,
            text: 'Don\'t share exact invoices or personal financial details',
          ),
        ],
      ),
    );
  }
}

// -------------------------
// Private Helper Widgets
// -------------------------
class _SectionIcon extends StatelessWidget {
  final Color backgroundColor;
  final Widget icon;
  final double size;

  const _SectionIcon({
    required this.backgroundColor,
    required this.icon,
    this.size = 30,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: icon,
    );
  }
}

class _BulletIcon extends StatelessWidget {
  final BulletType type;
  final Color color;

  const _BulletIcon({required this.type, required this.color});

  @override
  Widget build(BuildContext context) {
    final iconWidget = switch (type) {
      BulletType.check => AppAssets.iconsCircleCheck.svg(
        width: 18,
        height: 18,
        color: color,
      ),
      BulletType.cross => AppAssets.iconsCross.svg(
        width: 18,
        height: 18,
        color: color,
      ),
    };

    return iconWidget;
  }
}

class _StepItem extends StatelessWidget {
  final String text;

  const _StepItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(top: 5.h),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.grey6A7282,
            ),
          ),
          SizedBox(width: 10.w),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: AppText(
              text: text,
              textSize: 12.spMin,
              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }
}

class _PolicyLine extends StatelessWidget {
  final bool isGood;
  final String text;

  const _PolicyLine({required this.isGood, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          isGood
              ? AppAssets.iconsCircleCheck.svg(
                  width: 18,
                  height: 18,

                  color: const Color(0xFF1E9E62),
                )
              : AppAssets.iconsCircleX.svg(
                  width: 20,
                  height: 20,
                  color: const Color(0xFFE24646),
                ),
          SizedBox(width: 10.w),
          Expanded(
            child: AppText(
              text: text,
              textSize: 12.spMin,
              color: Color(0xFF8B5CF6),
            ),
          ),
        ],
      ),
    );
  }
}
