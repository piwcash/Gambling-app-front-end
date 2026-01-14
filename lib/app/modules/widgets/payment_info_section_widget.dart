import 'package:capturepro/app/modules/widgets/section_container.dart';
import 'package:flutter/material.dart';

class PaymentInfoSectionWidget extends StatelessWidget {
  final String payoutSchedule;
  final String currency;
  final String minimumPayout;
  final VoidCallback? onEdit;

  const PaymentInfoSectionWidget({
    super.key,
    required this.payoutSchedule,
    required this.currency,
    required this.minimumPayout,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: 'Payment information',
      onEdit: onEdit,
      child: Column(
        children: [
          _infoRow('Payout schedule', payoutSchedule),
          _infoRow('Currency', currency),
          _infoRow('Minimum payout', minimumPayout),
        ],
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
              
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
