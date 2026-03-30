import 'package:flutter/material.dart';
import '../../../../common/util/exports.dart';
import '../../../../constants/app_assets.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/custom_button.dart';

class PaymentMilestoneListWidget extends StatelessWidget {
  final List<MilestoneApiData> milestones;
  final Function(MilestoneApiData)? onPrimaryAction;
  final Function(MilestoneApiData)? onSecondaryAction;

  const PaymentMilestoneListWidget({
    super.key,
    required this.milestones,
    this.onPrimaryAction,
    this.onSecondaryAction,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Expanded(
                  child: AppText(
                    text: 'Payment Milestones',
                    textSize: 18.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                InkWell(
                  onTap: () => Navigator.maybePop(context),
                  borderRadius: BorderRadius.circular(999.r),
                  child: Padding(
                    padding: EdgeInsets.all(6.w),
                    child: Icon(
                      Icons.close,
                      size: 20.spMin,
                      color: AppColors.blue1E2939,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 6.h),
            AppText(
              text: 'Adjust dates, payment milestones, and add\nspecific terms for this project',
              textSize: 12.spMin,
              fontFamily: AppStrings.fontFamilyChivo,
              fontWeight: FontWeight.w400,
              color: AppColors.grey6A7282,
            ),
            SizedBox(height: 16.h),

            // Section header with total
            Row(
              children: [
                Expanded(
                  child: AppText(
                    text: 'Payment Milestones',
                    textSize: 14.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),
                AppText(
                  text: _calculateTotal(),
                  textSize: 14.spMin,
                  fontFamily: AppStrings.fontFamilyRocGrotesk,
                  fontWeight: FontWeight.w800,
                  color: AppColors.black,
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Divider(height: 1, color: AppColors.grey6A7282.withValues(alpha: 0.2)),
            SizedBox(height: 10.h),

            // Payment Stages container
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: AppColors.grey6A7282.withValues(alpha: 0.2),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: 'Payment Stages',
                    textSize: 12.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                  SizedBox(height: 12.h),
                  ...milestones.asMap().entries.map((entry) {
                    final isLast = entry.key == milestones.length - 1;
                    return Padding(
                      padding: EdgeInsets.only(bottom: isLast ? 0 : 12.h),
                      child: DynamicMilestoneCard(
                        data: entry.value,
                        onPrimaryAction: onPrimaryAction,
                        onSecondaryAction: onSecondaryAction,
                      ),
                    );
                  }),
                ],
              ),
            ),
            SizedBox(height: 14.h),

            // Info panel
            _InfoPanel(),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }

  String _calculateTotal() {
    // Parse amounts and sum them
    double total = 0;
    for (var milestone in milestones) {
      final amount = double.tryParse(milestone.amount.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0;
      total += amount;
    }
    return '\$${total.toStringAsFixed(0)}';
  }
}

/// =====================================================
/// API Data Model (matches your backend response)
/// =====================================================
class MilestoneApiData {
  final int id;
  final int number;
  final int status; // 0=pending, 1=releaseRequested, 2=inEscrow, 3=released
  final String amount;
  final String description;
  final DateTime? dueDate;
  final DateTime? releasedDate;
  final String? requesterName; // For status 1
  final DateTime? requestDate; // For status 1

  MilestoneApiData({
    required this.id,
    required this.number,
    required this.status,
    required this.amount,
    required this.description,
    this.dueDate,
    this.releasedDate,
    this.requesterName,
    this.requestDate,
  });

  factory MilestoneApiData.fromJson(Map<String, dynamic> json) {
    return MilestoneApiData(
      id: json['id'] as int,
      number: json['number'] as int,
      status: json['status'] as int, // 0, 1, 2, or 3
      amount: json['amount'] as String,
      description: json['description'] as String,
      dueDate: json['due_date'] != null ? DateTime.parse(json['due_date']) : null,
      releasedDate: json['released_date'] != null ? DateTime.parse(json['released_date']) : null,
      requesterName: json['requester_name'] as String?,
      requestDate: json['request_date'] != null ? DateTime.parse(json['request_date']) : null,
    );
  }
}

/// =====================================================
/// Dynamic Card: Single Widget, Multiple States
/// =====================================================
class DynamicMilestoneCard extends StatelessWidget {
  final MilestoneApiData data;
  final Function(MilestoneApiData)? onPrimaryAction;
  final Function(MilestoneApiData)? onSecondaryAction;

  const DynamicMilestoneCard({
    super.key,
    required this.data,
    this.onPrimaryAction,
    this.onSecondaryAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = _getThemeForStatus(data.status);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey6A7282.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Icon + Milestone Number + Status Badge + Amount
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildStatusIcon(data.status),
              SizedBox(width: 4.w),
              Expanded(
                child: Row(
                  children: [
                    AppText(
                      text: 'Milestone ${data.number}',
                      textSize: 16.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.blue4A5565,
                    ),
                    SizedBox(width: 6.w),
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
                text: data.amount,
                textSize: 18.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ],
          ),
          SizedBox(height: 10.h),

          // Description Box
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: const Color(0xFFFCF9FA),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: const Color(0xFFD1D5DC)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: 'Due upon completion of:',
                    textSize: 16.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey6A7282,
                  ),
                  SizedBox(height: 8.h),
                  AppText(
                    text: data.description,
                    textSize: 18.spMin,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 12.h),

          // Dynamic Content Based on Status
          _buildDynamicContent(context),
        ],
      ),
    );
  }

  /// Build the dynamic content section based on status
  Widget _buildDynamicContent(BuildContext context) {
    switch (data.status) {
      case 0:
      // Status 0: Pending - Show nothing or a pending indicator
        return SizedBox.shrink();

      case 1:
      // Status 1: Release Requested - Show request info + Approve & Decline buttons
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFBEB),
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(color: const Color(0xFFFDE68A)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 2.h),
                    child: AppAssets.iconsInfo.svg(
                      color: const Color(0xFFB45309),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          text: '${data.requesterName ?? 'User'} has requested release of this payment',
                          textSize: 11.5.spMin,
                          fontFamily: AppStrings.fontFamilyChivo,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF92400E),
                        ),
                        SizedBox(height: 3.h),
                        AppText(
                          text: 'Requested on ${_formatDate(data.requestDate)}',
                          textSize: 10.5.spMin,
                          fontFamily: AppStrings.fontFamilyChivo,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFFB45309),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 28.h,
                    child: CustomButton(
                      title: 'Approve & Release',
                      backGroundColor: AppColors.yellowFDC700,
                      borderRadius: 10,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                      textFontWeight: FontWeight.w700,
                      textSize: 12.5,
                      onTap: () => onPrimaryAction?.call(data),
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: SizedBox(
                    height: 28.h,
                    child: OutlinedButton(
                      onPressed: () => onSecondaryAction?.call(data),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        side: BorderSide(
                          color: AppColors.grey6A7282.withValues(alpha: 0.3),
                          width: 1.2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: AppText(
                        text: 'Decline',
                        textSize: 12.5.spMin,
                        fontFamily: AppStrings.fontFamilyRocGrotesk,
                        fontWeight: FontWeight.w700,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );

      case 2:
      // Status 2: In Escrow - Show "Release Payment" button
        return SizedBox(
          width: double.infinity,
          height: 33.h,
          child: OutlinedButton(
            onPressed: () => onPrimaryAction?.call(data),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFFF97316), width: 1.2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: AppText(
              text: 'Release Payment',
              textSize: 12.5.spMin,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
              fontWeight: FontWeight.w700,
              color: const Color(0xFFF97316),
            ),
          ),
        );

      case 3:
      // Status 3: Released - Show release date text only
        return AppText(
          text: 'Released on ${_formatDate(data.releasedDate)}',
          textSize: 14.spMin,
          fontFamily: AppStrings.fontFamilyChivo,
          fontWeight: FontWeight.w400,
          color: AppColors.grey6A7282,
        );

      default:
        return SizedBox.shrink();
    }
  }

  /// Get theme (colors, labels) based on status
  _MilestoneTheme _getThemeForStatus(int status) {
    switch (status) {
      case 0: // Pending
        return _MilestoneTheme(
          chipLabel: 'Pending',
          chipBg: const Color(0xFFF3F4F6),
          chipFg: const Color(0xFF6B7280),
          chipBorder: const Color(0xFFE5E7EB),
          iconColor: const Color(0xFF9CA3AF),
        );
      case 1: // Release Requested
        return _MilestoneTheme(
          chipLabel: 'Release Requested',
          chipBg: const Color(0xFFFFFBEB),
          chipFg: const Color(0xFFB45309),
          chipBorder: const Color(0xFFFDE68A),
          iconColor: const Color(0xFFF97316),
        );
      case 2: // In Escrow
        return _MilestoneTheme(
          chipLabel: 'In Escrow',
          chipBg: const Color(0xFFEFF6FF),
          chipFg: const Color(0xFF2563EB),
          chipBorder: const Color(0xFFBFDBFE),
          iconColor: const Color(0xFF2563EB),
        );
      case 3: // Released
        return _MilestoneTheme(
          chipLabel: 'Released',
          chipBg: const Color(0xFFECFDF3),
          chipFg: const Color(0xFF16A34A),
          chipBorder: const Color(0xFFBBF7D0),
          iconColor: const Color(0xFF16A34A),
        );
      default:
        return _MilestoneTheme(
          chipLabel: 'Unknown',
          chipBg: const Color(0xFFF3F4F6),
          chipFg: const Color(0xFF6B7280),
          chipBorder: const Color(0xFFE5E7EB),
          iconColor: const Color(0xFF9CA3AF),
        );
    }
  }

  /// Build status icon based on status code
  Widget _buildStatusIcon(int status) {
    Widget? icon;
    switch (status) {
      case 0: // Pending
        icon = AppAssets.iconsNoteTime.svg();
        break;
      case 1: // Release Requested
        icon = AppAssets.iconsInfo.svg();
        break;
      case 2: // In Escrow
        icon = AppAssets.iconsDollarSign.svg();
        break;
      case 3: // Released
        icon = AppAssets.iconsMilestoneCheck.svg();
        break;
      default:
        icon = Icon(Icons.help_outline);
    }
    return Container(width: 20, child: icon);
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'N/A';
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}

/// Helper Classes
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
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: border, width: 0.8),
      ),
      child: AppText(
        text: label,
        textSize: 12.spMin,
        fontFamily: AppStrings.fontFamilyChivo,
        fontWeight: FontWeight.w500,
        color: fg,
      ),
    );
  }
}

class _MilestoneTheme {
  final String chipLabel;
  final Color chipBg;
  final Color chipFg;
  final Color chipBorder;
  final Color iconColor;

  _MilestoneTheme({
    required this.chipLabel,
    required this.chipBg,
    required this.chipFg,
    required this.chipBorder,
    required this.iconColor,
  });
}

class _InfoPanel extends StatelessWidget {
  const _InfoPanel();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFBFDBFE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: 'How milestone payments work:',
            textSize: 12.5.spMin,
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF1D4ED8),
          ),
          SizedBox(height: 8.h),
          _Bullet(text: 'Payments are held in escrow until you approve each milestone'),
          SizedBox(height: 6.h),
          _Bullet(text: 'The professional can request payment release when work is completed'),
          SizedBox(height: 6.h),
          _Bullet(text: 'Review completed work before releasing each milestone'),
          SizedBox(height: 6.h),
          _Bullet(text: 'All transactions are secured through Stripe'),
        ],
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
          padding: EdgeInsets.only(top: 5.h),
          child: Container(
            width: 5.w,
            height: 5.w,
            decoration: const BoxDecoration(
              color: Color(0xFF2563EB),
              shape: BoxShape.circle,
            ),
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: AppText(
            text: text,
            textSize: 11.5.spMin,
            fontFamily: AppStrings.fontFamilyChivo,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF1E40AF),
          ),
        ),
      ],
    );
  }
}