import 'package:flutter/material.dart';

import '../../../../common/util/exports.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/custom_button.dart';

/// Page/widget version of the "Payment Milestones" screen.
/// Uses AppText, AppColors, AppStrings font families, and AppAssets.
///
/// Note:
/// - This is written as a widget so you can show it in a bottom sheet or as a page.
/// - Hook up onTap callbacks as needed.
class PaymentMilestonesWidget extends StatelessWidget {
  const PaymentMilestonesWidget({super.key});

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
          onTap: () {},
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
          onTap: () {},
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

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 12.h),

            // Header row
            Row(
              children: [
                Expanded(
                  child: AppText(
                    text: 'Payment Milestones',
                    textSize: 20.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),
                InkWell(
                  onTap: () => Navigator.maybePop(context),
                  borderRadius: BorderRadius.circular(999.r),
                  child: Padding(
                    padding: EdgeInsets.all(8.w),
                    child: Icon(
                      Icons.close,
                      size: 20.spMin,
                      color: AppColors.black,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 8.h),
            AppText(
              text:
                  'Adjust dates, payment milestones, and add\nspecific terms for this project',
              textSize: 14.spMin,
              fontFamily: AppStrings.fontFamilyChivo,
              fontWeight: FontWeight.w400,
              color: AppColors.grey6A7282,
            ),

            SizedBox(height: 16.h),

            // Section header
            Row(
              children: [
                Expanded(
                  child: AppText(
                    text: 'Payment Milestones',
                    textSize: 15.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),
                AppText(
                  text: '\$950',
                  textSize: 15.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w800,
                  color: AppColors.black,
                ),
              ],
            ),

            SizedBox(height: 10.h),
            Divider(height: 1, color: AppColors.grey6A7282.withOpacity(0.25)),
            SizedBox(height: 12.h),

            AppText(
              text: 'Payment Milestones',
              textSize: 14.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
            SizedBox(height: 6.h),
            AppText(
              text:
                  'Define payment stages with "due upon completion\nof..." for each milestone',
              textSize: 13.spMin,
              fontFamily: AppStrings.fontFamilyChivo,
              fontWeight: FontWeight.w400,
              color: AppColors.grey6A7282,
            ),

            SizedBox(height: 12.h),

            // Payment Stages container
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: AppColors.grey6A7282.withOpacity(0.25),
                ),
              ),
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

            // Info panel
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                // can map to AppColors if exists
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: const Color(0xFFBFDBFE)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: 'How milestone payments work:',
                    textSize: 13.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF1D4ED8),
                  ),
                  SizedBox(height: 10.h),
                  _Bullet(
                    text:
                        'Payments are held in escrow until you approve each milestone',
                  ),
                  SizedBox(height: 8.h),
                  _Bullet(
                    text:
                        'The professional can request payment release when work is completed',
                  ),
                  SizedBox(height: 8.h),
                  _Bullet(
                    text:
                        'Review completed work before releasing each milestone',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;

  const _Bullet({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 4.h),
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
            text: text,
            textSize: 12.5.spMin,
            fontFamily: AppStrings.fontFamilyChivo,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF1E40AF),
          ),
        ),
      ],
    );
  }
}

/// -----------------------------
/// Reusable milestone card widget
/// -----------------------------
enum MilestoneStatus { released, inEscrow, releaseRequested, pending }

class MilestoneRequestInfo {
  final String title;
  final String subtitle;

  MilestoneRequestInfo({required this.title, required this.subtitle});
}

enum MilestoneActionType { filledPrimary, outlineNeutral, outlineWarning }

class MilestoneActionData {
  final String label;
  final MilestoneActionType type;
  final VoidCallback onTap;

  MilestoneActionData({
    required this.label,
    required this.type,
    required this.onTap,
  });
}

class MilestoneData {
  final int number;
  final MilestoneStatus status;
  final String amountText;

  final String dueTitle;
  final String dueDescription;

  final String? footerText; // e.g. "Released on ..."
  final MilestoneRequestInfo? requestInfo;

  final MilestoneActionData? primaryAction;
  final MilestoneActionData? secondaryAction;

  MilestoneData({
    required this.number,
    required this.status,
    required this.amountText,
    this.dueTitle = 'Due upon completion of:',
    required this.dueDescription,
    this.footerText,
    this.requestInfo,
    this.primaryAction,
    this.secondaryAction,
  });
}

class MilestoneCardWidget extends StatelessWidget {
  final MilestoneData data;

  const MilestoneCardWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final theme = _MilestoneUiTheme.fromStatus(data.status);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey6A7282.withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // If you have status icons in AppAssets, swap to Image.asset/SvgPicture.asset here.
              _StatusIcon(status: data.status, color: theme.iconColor),
              SizedBox(width: 10.w),
              Expanded(
                child: Row(
                  children: [
                    AppText(
                      text: 'Milestone ${data.number}',
                      textSize: 13.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                    SizedBox(width: 8.w),
                    _StatusChip(
                      label: theme.chipLabel,
                      bg: theme.chipBg,
                      fg: theme.chipFg,
                      border: theme.chipBorder,
                    ),
                  ],
                ),
              ),
              AppText(
                text: data.amountText,
                textSize: 14.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w900,
                color: AppColors.black,
              ),
            ],
          ),

          SizedBox(height: 10.h),

          // Due box
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: data.dueTitle,
                  textSize: 12.5.spMin,
                  fontFamily: AppStrings.fontFamilyChivo,
                  fontWeight: FontWeight.w600,
                  color: AppColors.grey6A7282,
                ),
                SizedBox(height: 6.h),
                AppText(
                  text: data.dueDescription,
                  textSize: 13.5.spMin,
                  fontFamily: AppStrings.fontFamilyChivo,
                  fontWeight: FontWeight.w800,
                  color: AppColors.black,
                ),
              ],
            ),
          ),

          if (data.footerText != null) ...[
            SizedBox(height: 10.h),
            AppText(
              text: data.footerText!,
              textSize: 12.spMin,
              fontFamily: AppStrings.fontFamilyChivo,
              fontWeight: FontWeight.w600,
              color: AppColors.grey6A7282,
            ),
          ],

          if (data.requestInfo != null) ...[
            SizedBox(height: 10.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFBEB),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: const Color(0xFFFDE68A)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: data.requestInfo!.title,
                    textSize: 12.5.spMin,
                    fontFamily: AppStrings.fontFamilyChivo,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF92400E),
                  ),
                  SizedBox(height: 6.h),
                  AppText(
                    text: data.requestInfo!.subtitle,
                    textSize: 12.spMin,
                    fontFamily: AppStrings.fontFamilyChivo,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFB45309),
                  ),
                ],
              ),
            ),
          ],

          if (data.primaryAction != null || data.secondaryAction != null) ...[
            SizedBox(height: 12.h),
            Row(
              children: [
                if (data.primaryAction != null)
                  Expanded(
                    child: _MilestoneActionButton(action: data.primaryAction!),
                  ),
                if (data.primaryAction != null && data.secondaryAction != null)
                  SizedBox(width: 10.w),
                if (data.secondaryAction != null)
                  Expanded(
                    child: _MilestoneActionButton(
                      action: data.secondaryAction!,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  final Color border;

  const _StatusChip({
    required this.label,
    required this.bg,
    required this.fg,
    required this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999.r),
        border: Border.all(color: border),
      ),
      child: AppText(
        text: label,
        textSize: 11.spMin,
        fontFamily: AppStrings.fontFamilyChivo,
        fontWeight: FontWeight.w800,
        color: fg,
      ),
    );
  }
}

class _StatusIcon extends StatelessWidget {
  final MilestoneStatus status;
  final Color color;

  const _StatusIcon({required this.status, required this.color});

  @override
  Widget build(BuildContext context) {
    // If you have icons in AppAssets, replace this with Image/SVG usage:
    // return SvgPicture.asset(AppAssets.someIcon, colorFilter: ColorFilter.mode(color, BlendMode.srcIn));
    IconData icon;
    switch (status) {
      case MilestoneStatus.released:
        icon = Icons.check_circle;
        break;
      case MilestoneStatus.inEscrow:
        icon = Icons.attach_money;
        break;
      case MilestoneStatus.releaseRequested:
        icon = Icons.error;
        break;
      case MilestoneStatus.pending:
        icon = Icons.access_time_filled;
        break;
    }

    return Icon(icon, size: 20.spMin, color: color);
  }
}

class _MilestoneActionButton extends StatelessWidget {
  final MilestoneActionData action;

  const _MilestoneActionButton({required this.action});

  @override
  Widget build(BuildContext context) {
    // Uses your CustomButton for filled, and OutlinedButton for outlines.
    // If you have a custom outline button widget, tell me and I’ll swap it in.
    switch (action.type) {
      case MilestoneActionType.filledPrimary:
        return SizedBox(
          height: 44.h,
          child: CustomButton(
            title: action.label,
            backGroundColor: AppColors.yellowFDC700,
            borderRadius: 12,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            textFontWeight: FontWeight.w600,
            textSize: 14,
            onTap: action.onTap,
          ),
        );

      case MilestoneActionType.outlineNeutral:
        return SizedBox(
          height: 44.h,
          child: OutlinedButton(
            onPressed: action.onTap,
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: AppColors.grey6A7282.withOpacity(0.25)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: AppText(
              text: action.label,
              textSize: 14.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
          ),
        );

      case MilestoneActionType.outlineWarning:
        return SizedBox(
          height: 44.h,
          child: OutlinedButton(
            onPressed: action.onTap,
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFFF97316)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: AppText(
              text: action.label,
              textSize: 14.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w700,
              color: const Color(0xFFF97316),
            ),
          ),
        );
    }
  }
}

class _MilestoneUiTheme {
  final String chipLabel;
  final Color chipBg;
  final Color chipFg;
  final Color chipBorder;
  final Color iconColor;

  _MilestoneUiTheme({
    required this.chipLabel,
    required this.chipBg,
    required this.chipFg,
    required this.chipBorder,
    required this.iconColor,
  });

  static _MilestoneUiTheme fromStatus(MilestoneStatus status) {
    switch (status) {
      case MilestoneStatus.released:
        return _MilestoneUiTheme(
          chipLabel: 'Released',
          chipBg: const Color(0xFFECFDF3),
          chipFg: const Color(0xFF16A34A),
          chipBorder: const Color(0xFFBBF7D0),
          iconColor: const Color(0xFF16A34A),
        );
      case MilestoneStatus.inEscrow:
        return _MilestoneUiTheme(
          chipLabel: 'In Escrow',
          chipBg: const Color(0xFFEFF6FF),
          chipFg: const Color(0xFF2563EB),
          chipBorder: const Color(0xFFBFDBFE),
          iconColor: const Color(0xFF2563EB),
        );
      case MilestoneStatus.releaseRequested:
        return _MilestoneUiTheme(
          chipLabel: 'Release Requested',
          chipBg: const Color(0xFFFFFBEB),
          chipFg: const Color(0xFFB45309),
          chipBorder: const Color(0xFFFDE68A),
          iconColor: const Color(0xFFF97316),
        );
      case MilestoneStatus.pending:
        return _MilestoneUiTheme(
          chipLabel: 'Pending',
          chipBg: const Color(0xFFF3F4F6),
          chipFg: const Color(0xFF374151),
          chipBorder: const Color(0xFFE5E7EB),
          iconColor: AppColors.grey6A7282,
        );
    }
  }
}
