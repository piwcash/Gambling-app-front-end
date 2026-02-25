// ignore_for_file: unused_element

import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/icon_title_widget.dart';
import 'package:capturepro/app/modules/widgets/section_container.dart';
import 'package:flutter/material.dart';

class BankDetailsSectionWidget extends StatelessWidget {
  final String bankName;
  // final String accountHolderName;
  // final String routingNumber;
  final String accountNumber;
  final VoidCallback onEdit;

  const BankDetailsSectionWidget({
    super.key,
    required this.bankName,
    // required this.accountHolderName,
    // required this.routingNumber,
    required this.accountNumber,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: AppStrings.paymentInformation,
      onEdit: onEdit,
      child: Column(
        children: [
          IconTitleWidget(icon: AppAssets.iconsLandmark, title: bankName),
          10.verticalSpace,
          // IconTitleWidget(icon: AppAssets.iconsUser2, title: accountHolderName),
          // 10.verticalSpace,
          // IconTitleWidget(icon: AppAssets.iconsCard3, title: routingNumber),
          // 10.verticalSpace,
          IconTitleWidget(icon: AppAssets.iconsCard3, title: accountNumber),

          // _row('Bank', bankName),
          // _row('Account', '**** $last4'),
          // _row('Currency', currency),
        ],
      ),
    );
  }

  Widget _row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(child: Text(title, style: const TextStyle(fontSize: 12))),
          Text(
            value,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
