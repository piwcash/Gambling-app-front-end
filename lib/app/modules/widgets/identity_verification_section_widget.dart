import 'package:capturepro/app/modules/widgets/section_container.dart';
import 'package:flutter/material.dart';

class IdentityVerificationSectionWidget extends StatelessWidget {
  final bool isVerified;

  const IdentityVerificationSectionWidget({
    super.key,
    required this.isVerified,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: 'Identity verification',
      child: Row(
        children: [
          Icon(
            isVerified ? Icons.check_circle : Icons.pending,
            color: isVerified ? Colors.green : Colors.orange,
          ),
          const SizedBox(width: 8),
          Text(
            isVerified ? 'Verified' : 'Pending verification',
            style: const TextStyle(fontSize: 13),
          ),
        ],
      ),
    );
  }
}
