import 'package:flutter/material.dart';

class CustomCheckboxRichText extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final List<InlineSpan> textSpans;
  final double? borderRadius;
  final Color? borderColor;

  const CustomCheckboxRichText({
    super.key,
    required this.value,
    required this.onChanged,
    required this.textSpans,
    this.borderRadius,
    this.borderColor,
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
                borderRadius: BorderRadius.circular(borderRadius ?? 4),
                border: Border.all(
                  color: borderColor ?? const Color(0xFFFFC107),
                  width: 2,
                ),
              ),
              child: value
                  ? const Icon(Icons.check, size: 14, color: Colors.black)
                  : null,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 14, color: Colors.black),
                children: textSpans,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
