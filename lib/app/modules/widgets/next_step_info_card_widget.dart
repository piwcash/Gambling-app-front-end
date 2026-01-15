import 'package:capturepro/app/common/util/exports.dart';
import 'package:flutter/material.dart';

class NextStepsInfoCard extends StatelessWidget {
  final String title;
  final String description;

  const NextStepsInfoCard({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.greenF0FDF4,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.greenB9F8CF),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$title ',
              style: TextStyle(
                fontSize: 12.5.spMin,
                fontWeight: FontWeight.w500,
                color: AppColors.green0D542B,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
              ),
            ),
            TextSpan(
              text: description,
              style: TextStyle(
                fontSize: 12.5.spMin,
                fontWeight: FontWeight.w400,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                height: 1.3,
                color: AppColors.green0D542B,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
