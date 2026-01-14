import 'dart:ui';

import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';

class ConsentCardWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const ConsentCardWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.greyE5E5E5),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F000000),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Checkbox
            GestureDetector(
              onTap: () => onChanged(!value),
              child: Container(
                height: 20,
                width: 20,
                decoration: BoxDecoration(
                  color: value ? AppColors.yellowC49000 : Colors.transparent,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: value
                        ? AppColors.yellowC49000
                        : AppColors.yellowC49000,
                  ),
                ),
                child: value
                    ? const Icon(Icons.check, size: 14, color: Colors.white)
                    : null,
              ),
            ),

            const SizedBox(width: 12),

            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: title,

                    textSize: 16.spMin,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black,

                    // style: const TextStyle(
                    //   fontSize: 14,
                    //   fontWeight: FontWeight.w600,
                    //   color: Color(0xFF1F1F1F),
                    // ),
                  ),
                  5.verticalSpace,
                  AppText(
                    text: subtitle,
                    textSize: 14.spMin,
                    fontWeight: FontWeight.w400,
                    color: AppColors.blue4A5565,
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
