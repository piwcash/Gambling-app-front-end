import 'package:capturepro/app/modules/customer/customer_more/customer_payment/payment_milstone_widget.dart';
import 'package:capturepro/app/modules/widgets/release_payment_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../../common/util/exports.dart';
import '../../../../constants/app_assets.dart';
import '../../../widgets/app_text.dart';

class PaymentMilestonesPage extends StatelessWidget {
  const PaymentMilestonesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final milestones = <MilestoneData>[
      MilestoneData(
        number: 1,
        status: MilestoneStatus.released,
        amountText: '\$2,000',
        dueDescription: 'Buying materials',
        footerText: 'Released on 2024-11-20',
      ),
      MilestoneData(
        number: 2,
        status: MilestoneStatus.inEscrow,
        amountText: '\$1,500',
        dueDescription: 'Demolition and preparation',
        primaryAction: MilestoneActionData(
          label: 'Release Payment',
          type: MilestoneActionType.outlineWarning,
          onTap:
              () {
            showModalBottomSheet(
              context: context,
              backgroundColor: Colors.transparent,
              isScrollControlled: true,
              builder: (_) => const ReleasePaymentSheet(),
            );
          },
        ),
      ),
      MilestoneData(
        number: 3,
        status: MilestoneStatus.releaseRequested,
        amountText: '\$2,500',
        dueDescription: 'Installing cabinets and countertops',
        requestInfo: MilestoneRequestInfo(
          title: 'John Smith has requested release of this payment',
          subtitle: 'Requested on 2024-11-23',
        ),
        primaryAction: MilestoneActionData(
          label: 'Approve & Release',
          type: MilestoneActionType.filledPrimary,
          onTap:
              () {
            showModalBottomSheet(
              context: context,
              backgroundColor: Colors.transparent,
              isScrollControlled: true,
              builder: (_) => const ReleasePaymentSheet(),
            );
          },
        ),
        secondaryAction: MilestoneActionData(
          label: 'Decline',
          type: MilestoneActionType.outlineNeutral,
          onTap: () {},
        ),
      ),
      MilestoneData(
        number: 4,
        status: MilestoneStatus.pending,
        amountText: '\$1,500',
        dueDescription: 'Final inspection and cleanup',
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(
        0xFFF7F8FA,
      ), // swap to AppColors if you have it
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AppText(
                    text: 'Payment Milestones',
                    textSize: 20.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                    onClose: () => Get.back(),
                  ),
                ],
              ),

              SizedBox(height: 8.h),
              AppText(
                text:
                    'Adjust dates, payment milestones, and add\nspecific terms for this project',
                textSize: 13.spMin,
                height: 1.35,
                fontFamily: AppStrings.fontFamilyChivo,
                fontWeight: FontWeight.w400,
                color: AppColors.grey6A7282,
              ),

              SizedBox(height: 10.h),
              Divider(height: 1,
                  color: AppColors.grey6A7282.withValues(alpha: 0.25)),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(
                    child: AppText(
                      text: 'Payment Milestones',
                      textSize: 15.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black,
                    ),
                  ),
                  AppText(
                    text: '\$950',
                    textSize: 15.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black,
                  ),
                ],
              ),

              SizedBox(height: 6.h),
              AppText(
                text:
                    'Define payment stages with "due upon completion\nof..." for each milestone',
                textSize: 13.spMin,
                height: 1.35,
                fontFamily: AppStrings.fontFamilyChivo,
                fontWeight: FontWeight.w400,
                color: AppColors.grey6A7282,
              ),
              SizedBox(height: 12.h),

              // Section container ("Payment Stages")
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.grey6A7282.withValues(alpha: 0.25),
                  ),
                ),
                padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: 'Payment Stages',
                      textSize: 13.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                    SizedBox(height: 10.h),
                    ...milestones.map(
                      (m) => Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: MilestoneCardWidget(data: m),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 14.h),

              // Info panel at bottom
              _InfoPanel(
                title: 'How milestone payments work:',
                bullets: const [
                  'Payments are held in escrow until you approve each milestone',
                  'The professional can request payment release when work is completed',
                  'Review completed work before releasing each milestone',
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TopBar extends StatelessWidget {
  final String title;
  final VoidCallback onClose;

  const TopBar({super.key, required this.title, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppText(
            text: title,
            textSize: 20.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w800,
            color: AppColors.black,
          ),
        ),

        // If you have an asset close icon, use it here.
        // Otherwise keep the Material icon.
        InkWell(
          onTap: onClose,
          borderRadius: BorderRadius.circular(999.r),
          child: Padding(
            padding: EdgeInsets.all(8.w),
            child: Icon(Icons.close, size: 20.spMin, color: AppColors.black),
          ),
        ),


        InkWell(
          onTap: onClose,
          borderRadius: BorderRadius.circular(999.r),
          child: Padding(
            padding: EdgeInsets.all(8.w),
            child:
            AppAssets.iconsCross.svg( // <-- replace with your actual asset key

              color: AppColors.black0A0A0A,
            ),
          ),
        ),
      ],
    );
  }
}

class _InfoPanel extends StatelessWidget {
  final String title;
  final List<String> bullets;

  const _InfoPanel({required this.title, required this.bullets});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF), // map to AppColors if available
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFBFDBFE)),
      ),
      padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: title,
            textSize: 13.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF1D4ED8),
          ),
          SizedBox(height: 10.h),
          ...bullets.map(
            (b) => Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 3.h),
                    child: Container(
                      width: 6.w,
                      height: 6.w,
                      decoration: const BoxDecoration(
                        color: Color(0xFF2563EB),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: AppText(
                      text: b,
                      textSize: 12.5.spMin,
                      height: 1.35,
                      fontFamily: AppStrings.fontFamilyChivo,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF1E40AF),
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
