import 'package:capturepro/app/common/util/exports.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomRangeSlider extends StatefulWidget {
  final String? title;
  final double min;
  final double max;
  final RangeValues initialValues;
  final Function(RangeValues) onChanged;
  final String? prefix;
  final String? suffix;
  final int? divisions;

  const CustomRangeSlider({
    super.key,
    this.title,
    required this.min,
    required this.max,
    required this.initialValues,
    required this.onChanged,
    this.prefix,
    this.suffix,
    this.divisions,
  });

  @override
  State<CustomRangeSlider> createState() => _CustomRangeSliderState();
}

class _CustomRangeSliderState extends State<CustomRangeSlider> {
  late RangeValues _currentRangeValues;

  @override
  void initState() {
    super.initState();
    _currentRangeValues = widget.initialValues;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Range Slider
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 4.h,
            activeTrackColor: AppColors.greyD08700, // Brown/tan color for active track
            inactiveTrackColor: AppColors.greyE5E7EB, // Light gray for inactive
            overlayColor: Colors.transparent,
            rangeThumbShape: CustomRangeSliderThumbShape(
              enabledThumbRadius: 10.r,
              outerCircleRadius: 20.r,
            ),
            rangeTrackShape: RoundedRectRangeSliderTrackShape(),
            showValueIndicator: ShowValueIndicator.never,
          ),
          child: RangeSlider(
            values: _currentRangeValues,
            min: widget.min,
            max: widget.max,
            divisions: widget.divisions,
            onChanged: (RangeValues values) {
              setState(() {
                _currentRangeValues = values;
              });
              widget.onChanged(values);
            },
          ),
        ),
      ],
    );
  }
}

// Custom thumb shape with outer circle matching the image
class CustomRangeSliderThumbShape extends RangeSliderThumbShape {
  final double enabledThumbRadius;
  final double outerCircleRadius;

  const CustomRangeSliderThumbShape({
    this.enabledThumbRadius = 16.0,
    this.outerCircleRadius = 28.0,
  });

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return Size.fromRadius(outerCircleRadius);
  }

  @override
  void paint(
      PaintingContext context,
      Offset center, {
        required Animation<double> activationAnimation,
        required Animation<double> enableAnimation,
        bool isDiscrete = false,
        bool isEnabled = false,
        bool? isOnTop,
        TextDirection? textDirection,
        required SliderThemeData sliderTheme,
        Thumb? thumb,
        bool? isPressed,
      }) {
    final Canvas canvas = context.canvas;

    // Draw outer circle (light yellow/cream)
    final outerPaint = Paint()
      ..color = AppColors.yellowFFF085 // Light yellow outer glow
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, outerCircleRadius, outerPaint);


    // Draw inner circle (brown/tan)
    final innerPaint = Paint()
      ..color = AppColors.greyD08700// Brown/tan color
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, enabledThumbRadius, innerPaint);

  }
}