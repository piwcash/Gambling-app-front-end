import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';

class SectionContainer extends StatelessWidget {
  final String title;
  final VoidCallback? onEdit;
  final Widget child;

  const SectionContainer({
    super.key,
    required this.title,
    required this.child,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.greyE5E5E5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppText(
                text: title,
                textSize: 16.spMin,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
              ),
              const Spacer(),
              if (onEdit != null)
                GestureDetector(
                  onTap: onEdit,
                  child: AppText(
                    text: AppStrings.edit,
                    textSize: 16.spMin,
                    fontWeight: FontWeight.w500,
                    color: AppColors.yellowA65F00,
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                  ),
                ),
            ],
          ),
          12.verticalSpace,
          child,
        ],
      ),
    );
  }
}
