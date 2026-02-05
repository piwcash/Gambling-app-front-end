import 'package:capturepro/app/common/util/exports.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

class ReadMoreText extends StatefulWidget {
  final String text;
  final int trimLines;
  final double? fontSize;
  final Color? textColor;

  const ReadMoreText({
    super.key,
    required this.text,
    this.trimLines = 3,
    this.fontSize,
    this.textColor,
  });

  @override
  State<ReadMoreText> createState() => _ReadMoreTextState();
}

class _ReadMoreTextState extends State<ReadMoreText> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textSpan = TextSpan(
          text: widget.text,
          style: TextStyle(
            fontFamily: AppStrings.fontFamilyRocGrotesk,
            fontSize: widget.fontSize ?? 12,
            fontWeight: FontWeight.w400,
            color: widget.textColor ?? AppColors.black364153,
            height: 1.25,
          ),
        );

        final textPainter = TextPainter(
          text: textSpan,
          maxLines: widget.trimLines,
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: constraints.maxWidth);

        final isOverflowing = textPainter.didExceedMaxLines;

        return RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: isExpanded || !isOverflowing
                    ? widget.text
                    : _trimText(widget.text),
                style: textSpan.style,
              ),
              if (isOverflowing)
                TextSpan(
                  text: isExpanded ? "  Read less" : "  See more",
                  style: TextStyle(
                    fontFamily: AppStrings.fontFamilyRocGrotesk,
                    fontSize: 12,
                    color: AppColors.yellowA65F00,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      setState(() => isExpanded = !isExpanded);
                    },
                ),
            ],
          ),
        );
      },
    );
  }
}

String _trimText(String text) {
  const int cutoff = 80; // tweak for your UI
  if (text.length <= cutoff) return text;
  return "${text.substring(0, cutoff)}...";
}
