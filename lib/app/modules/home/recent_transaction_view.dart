import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/modules/home/home_controller.dart';

class RecentTransactionView extends StatelessWidget {
  const RecentTransactionView({super.key});

  static const List<String> _filters = ['All', 'Incoming', 'Outgoing'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(15.w, 10.h, 15.w, 28.h),
          children: [
            const CommonHeader(title: 'Recent Transactions'),
            yHeight(24.h),
            Row(
              children: [
                for (final filter in _filters) ...[
                  Expanded(
                    child: _TransactionFilterChip(
                      title: filter,
                      isSelected: filter == _filters.first,
                    ),
                  ),
                  if (filter != _filters.last) xWidth(12.w),
                ],
              ],
            ),
            yHeight(16.h),
            for (final transaction in transactions) ...[
              _TransactionItem(transaction: transaction),
              if (transaction != transactions.last) yHeight(10.h),
            ],
          ],
        ),
      ),
    );
  }
}

class _TransactionFilterChip extends StatelessWidget {
  final String title;
  final bool isSelected;

  const _TransactionFilterChip({required this.title, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 33.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.amaranth : AppColors.transparent,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: isSelected
              ? AppColors.amaranth
              : AppColors.white.withValues(alpha: 0.12),
        ),
      ),
      child: AppText(
        text: title,
        color: isSelected ? AppColors.whiteFCFDFD : AppColors.grey929292,
        fontWeight: FontWeight.w600,
        fontFamily: AppStrings.fontFamilyManrope,
      ),
    );
  }
}

class _TransactionItem extends StatelessWidget {
  final TransactionItemData transaction;

  const _TransactionItem({required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: AppColors.black0D1114,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          transaction.icon.svg(width: 30.w, height: 30.w),
          xWidth(9.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: transaction.title,
                  color: AppColors.whiteFCFDFD,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
                yHeight(2.h),
                AppText(
                  text: transaction.date,
                  textSize: 12.spMin,
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppStrings.fontFamilyManrope,
                ),
              ],
            ),
          ),
          AppText(
            text: transaction.amount,
            color: transaction.amountColor,
            fontWeight: FontWeight.w700,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
        ],
      ),
    );
  }
}
