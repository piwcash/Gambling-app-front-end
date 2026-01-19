import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:flutter/material.dart';

class ActionCardButton extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const ActionCardButton({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        elevation: 1,
        borderRadius: BorderRadius.circular(10),
        shadowColor: isSelected ? AppColors.black : Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: AppText(
                text: title,
                textSize: 16.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: isSelected ? AppColors.black : AppColors.grey676D73,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
