import 'package:capturepro/app/common/util/exports.dart';
import 'package:flutter/material.dart';

class CustomCheckboxTile extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final String text;
  final VoidCallback? onTextTap;

  const CustomCheckboxTile({
    super.key,
    required this.value,
    required this.onChanged,
    required this.text,
    this.onTextTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => onChanged(!value),
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: value ? AppColors.yellowFDC700 : Colors.transparent,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.yellowFDC700, width: 2),
              ),
              child: value
                  ? const Icon(Icons.check, size: 14, color: Colors.black)
                  : null,
            ),
          ),
          5.horizontalSpace,
          Expanded(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: text,
                    style: TextStyle(
                      color: AppColors.blue101828,
                      fontWeight: FontWeight.w500,
                      decorationColor: AppColors.blue101828,
                      fontSize: 16.spMin,
                      fontFamily: AppStrings.fontFamilyRocGrotesk,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  final VoidCallback? onTextTap;

  const CustomCheckbox({
    super.key,
    required this.value,
    required this.onChanged,

    this.onTextTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => onChanged(!value),
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: value ? AppColors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.greyD1D5DC, width: 1),
              ),
              child: value
                  ? const Icon(Icons.check, size: 14, color: Colors.black)
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
