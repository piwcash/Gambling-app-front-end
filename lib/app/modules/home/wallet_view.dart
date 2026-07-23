import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/models/wallet_transaction_model.dart'
    as wallet_transaction;
import 'package:sportbetting/app/modules/home/home_controller.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class WalletView extends GetView<HomeController> {
  const WalletView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColors.amaranth,
          backgroundColor: AppColors.black0D1114,
          onRefresh: () => controller.fetchTransaction(openWallet: false),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(15.w, 10.h, 15.w, 28.h),
            children: [
              const CommonHeader(title: 'Wallet'),
              yHeight(22.h),
              GetBuilder<HomeController>(
                builder: (controller) {
                  return _WalletBalanceCard(
                    tokens:
                        controller.walletTransactonModel?.data?.currentTokens ??
                        '0',
                  );
                },
              ),
              yHeight(18.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Get.toNamed(Routes.VOTE_BALANCE),
                    child: AppAssets.iconsAddToken.svg(),
                  ),
                  GestureDetector(
                    onTap: () => Get.toNamed(
                      Routes.Withdrawal,
                      arguments: {
                        'currentTokens':
                            controller
                                .walletTransactonModel
                                ?.data
                                ?.currentTokens ??
                            '0',
                      },
                    ),
                    child: AppAssets.iconsWithdraw.svg(),
                  ),
                  GestureDetector(
                    onTap: () => Get.toNamed(Routes.RECENT_TRANSACTION),
                    child: AppAssets.iconsTransaction.svg(),
                  ),
                ],
              ),
              yHeight(18.h),
              AppText(
                text: 'Recent Transactions',
                textSize: 14.spMin,
                color: AppColors.whiteFCFDFD,
                fontWeight: FontWeight.w700,
                fontFamily: AppStrings.fontFamilyManrope,
              ),
              yHeight(10.h),
              GetBuilder<HomeController>(
                builder: (controller) {
                  final transactions =
                      controller
                          .walletTransactonModel
                          ?.data
                          ?.transactions
                          ?.data ??
                      [];
                  final previewTransactions = transactions.take(3).toList();

                  if (transactions.isEmpty) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 18.h),
                      child: AppText(
                        text: 'No transactions found',
                        textAlign: TextAlign.center,
                        textSize: 14.spMin,
                        color: AppColors.grey929292,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppStrings.fontFamilyManrope,
                      ),
                    );
                  }

                  return Column(
                    children: [
                      for (final transaction in previewTransactions) ...[
                        _TransactionItem(transaction: transaction),
                        if (transaction != previewTransactions.last)
                          yHeight(10.h),
                      ],
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WalletBalanceCard extends StatelessWidget {
  final String tokens;

  const _WalletBalanceCard({required this.tokens});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90.h,
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF521F25), Color(0xFFCF4046), Color(0xFF1D1F22)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1B0306), Color(0xFF06080A)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(11.r),
        ),
        child: Row(
          children: [
            AppAssets.imagesBlcVote.png(width: 70.w),
            xWidth(10.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: 'Available Balance',
                    textSize: 14.spMin,
                    color: AppColors.grey929292,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppStrings.fontFamilyManrope,
                  ),
                  yHeight(3.h),
                  AppText(
                    text: '$tokens Tokens',
                    textSize: 30.spMin,
                    color: AppColors.whiteFCFDFD,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppStrings.fontFamilyManrope,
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

class _TransactionItem extends StatelessWidget {
  final wallet_transaction.Datas transaction;

  const _TransactionItem({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isIncoming = _isIncomingTransaction(transaction);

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
          _transactionIcon(transaction).svg(),
          xWidth(9.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: _transactionTitle(transaction),
                  color: AppColors.whiteFCFDFD,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppStrings.fontFamilyManrope,
                  maxlines: 1,
                ),
                yHeight(2.h),
                AppText(
                  text: _formatTransactionDate(transaction.createdAt),
                  textSize: 12.spMin,
                  color: AppColors.grey929292,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppStrings.fontFamilyManrope,
                  maxlines: 1,
                ),
              ],
            ),
          ),
          AppText(
            text: _formatTransactionAmount(transaction, isIncoming),
            color: isIncoming ? AppColors.green00C951 : AppColors.redFF2C32,
            fontWeight: FontWeight.w700,
            fontFamily: AppStrings.fontFamilyManrope,
          ),
        ],
      ),
    );
  }

  bool _isIncomingTransaction(wallet_transaction.Datas transaction) {
    final type = transaction.type?.toLowerCase() ?? '';
    return type.contains('purchase') ||
        type.contains('deposit') ||
        type.contains('credit') ||
        type.contains('won') ||
        type.contains('win');
  }

  String _transactionIcon(wallet_transaction.Datas transaction) {
    if (_isIncomingTransaction(transaction)) return AppAssets.iconsBitAdd;
    return AppAssets.iconsBitLoss;
  }

  String _transactionTitle(wallet_transaction.Datas transaction) {
    final type = transaction.type?.trim();
    if (type == null || type.isEmpty) {
      return transaction.status ?? 'Transaction';
    }

    return type
        .split(RegExp(r'[_\s-]+'))
        .where((word) => word.isNotEmpty)
        .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');
  }

  String _formatTransactionAmount(
    wallet_transaction.Datas transaction,
    bool isIncoming,
  ) {
    final amount = transaction.tokenAmount ?? transaction.amountInCents ?? 0;
    final sign = isIncoming ? '+' : '-';
    return '$sign$amount TK';
  }

  String _formatTransactionDate(String? value) {
    if (value == null || value.trim().isEmpty) return '--';

    final parsedDateTime = DateTime.tryParse(value);
    if (parsedDateTime == null) return value;

    final utcDateTime = parsedDateTime.isUtc
        ? parsedDateTime
        : DateTime.utc(
            parsedDateTime.year,
            parsedDateTime.month,
            parsedDateTime.day,
            parsedDateTime.hour,
            parsedDateTime.minute,
            parsedDateTime.second,
          );
    final dateTime = utcDateTime.add(
      Duration(hours: _isEasternDaylightTime(utcDateTime) ? -4 : -5),
    );

    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final hour = dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = dateTime.hour >= 12 ? 'PM' : 'AM';
    return '${months[dateTime.month - 1]} ${dateTime.day}, ${dateTime.year} - $hour:$minute $period';
  }

  bool _isEasternDaylightTime(DateTime utcDateTime) {
    final dstStart = _secondSundayOfMarchUtc(utcDateTime.year);
    final dstEnd = _firstSundayOfNovemberUtc(utcDateTime.year);

    return !utcDateTime.isBefore(dstStart) && utcDateTime.isBefore(dstEnd);
  }

  DateTime _secondSundayOfMarchUtc(int year) {
    final marchFirst = DateTime.utc(year, DateTime.march);
    final daysUntilSunday = (DateTime.sunday - marchFirst.weekday + 7) % 7;
    final firstSunday = marchFirst.add(Duration(days: daysUntilSunday));
    final secondSunday = firstSunday.add(const Duration(days: 7));

    return DateTime.utc(year, DateTime.march, secondSunday.day, 7);
  }

  DateTime _firstSundayOfNovemberUtc(int year) {
    final novemberFirst = DateTime.utc(year, DateTime.november);
    final daysUntilSunday = (DateTime.sunday - novemberFirst.weekday + 7) % 7;
    final firstSunday = novemberFirst.add(Duration(days: daysUntilSunday));

    return DateTime.utc(year, DateTime.november, firstSunday.day, 6);
  }
}
