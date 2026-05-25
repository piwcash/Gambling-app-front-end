import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/common_info_card.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(15.w, 55.h, 15.w, 25.h),
        child: Column(
          children: [
            const CommonHeader(title: 'About Us'),
            yHeight(28.h),
            const _BrandBlock(),
            yHeight(26.h),
            CommonInfoCard(
              title: 'Our Mission',
              margin: EdgeInsets.zero,
              padding: EdgeInsets.fromLTRB(14.w, 15.h, 14.w, 16.h),
              borderRadius: 8.r,
              child: AppText(
                text:
                    'FanVote is the premier platform for football fans worldwide to voice their opinions and celebrate the beautiful game. We believe that every fan’s voice matters, and we’re committed to creating a community where passion meets democracy.',
                textSize: 14.spMin,
                color: AppColors.grey929292,
                fontWeight: FontWeight.w400,
                fontFamily: AppStrings.fontFamilyManrope,
                lineHeight: 1.5,
              ),
            ),
            yHeight(12.h),
            const _FeatureTile(
              icon: Icons.emoji_events_outlined,
              iconBackgroundColor: Color(0xFF148800),
              title: 'Real-Time Voting',
              description:
                  'Vote for the best and worst players during live matches and see results instantly.',
            ),
            yHeight(12.h),
            const _FeatureTile(
              icon: Icons.group_outlined,
              iconBackgroundColor: Color(0xFF2E56AE),
              title: 'Global Community',
              description:
                  'Join millions of football fans from around the world sharing their passion.',
            ),
            yHeight(12.h),
            const _FeatureTile(
              icon: Icons.language,
              iconBackgroundColor: Color(0xFFE53658),
              title: 'All Leagues Covered',
              description:
                  'From Premier League to La Liga, we cover all major football leagues and tournaments.',
            ),
            yHeight(12.h),
            const _FeatureTile(
              icon: Icons.favorite_border,
              iconBackgroundColor: Color(0xFF9B32D9),
              title: 'Fair & Transparent',
              description:
                  'Every vote counts equally, with transparent statistics and real-time updates.',
            ),
            yHeight(12.h),
            CommonInfoCard(
              title: 'Contact Information',
              margin: EdgeInsets.zero,
              padding: EdgeInsets.fromLTRB(14.w, 15.h, 14.w, 17.h),
              borderRadius: 8.r,
              child: AppText(
                text:
                    'Email: support@fanvote.com\nWebsite: www.fanvote.com\nAddress: 123 Football Street, Sports City, SC 12345',
                textSize: 14.spMin,
                color: AppColors.grey929292,
                fontWeight: FontWeight.w400,
                fontFamily: AppStrings.fontFamilyManrope,
                lineHeight: 1.8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BrandBlock extends StatelessWidget {
  const _BrandBlock();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppAssets.iconsAboutUs.png(width: 80.w),
        yHeight(15.h),
        AppText(
          text: 'FanVote',
          textSize: 29.spMin,
          color: AppColors.whiteFCFDFD,
          fontWeight: FontWeight.w700,
          fontFamily: AppStrings.fontFamilyManrope,
          textAlign: TextAlign.center,
        ),
        AppText(
          text: 'Vote for Your Champions',
          textSize: 14.spMin,
          color: AppColors.grey929292,
          fontWeight: FontWeight.w400,
          fontFamily: AppStrings.fontFamilyManrope,
          textAlign: TextAlign.center,
        ),
        yHeight(5.h),
        AppText(
          text: 'Version 1.0.0',
          textSize: 14.spMin,
          color: AppColors.whiteFCFDFD,
          fontWeight: FontWeight.w400,
          fontFamily: AppStrings.fontFamilyManrope,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final Color iconBackgroundColor;
  final String title;
  final String description;

  const _FeatureTile({
    required this.icon,
    required this.iconBackgroundColor,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34.w,
            height: 34.w,
            decoration: BoxDecoration(
              color: iconBackgroundColor,
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Icon(icon, color: AppColors.whiteFCFDFD, size: 20.spMin),
          ),
          xWidth(12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: title,
                  textSize: 14.spMin,
                  color: AppColors.whiteFCFDFD,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
                yHeight(2.h),
                AppText(
                  text: description,
                  textSize: 12.spMin,
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppStrings.fontFamilyManrope,
                  lineHeight: 1.25,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
