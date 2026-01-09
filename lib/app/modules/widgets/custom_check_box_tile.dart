import 'package:capturepro/app/common/util/exports.dart';

import 'package:capturepro/app/modules/widgets/app_text.dart';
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => onChanged(!value),
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: value ? const Color(0xFFFFC107) : Colors.transparent,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: const Color(0xFFFFC107), width: 2),
              ),
              child: value
                  ? const Icon(Icons.check, size: 14, color: Colors.black)
                  : null,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: GestureDetector(
              onTap: onTextTap,
              child: AppText(
                text: text,

                fontFamily: AppStrings.fontFamilyRocGrotesk,
                textSize: 16.spMin,
                fontWeight: FontWeight.w500,
                color: AppColors.blue101828,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
