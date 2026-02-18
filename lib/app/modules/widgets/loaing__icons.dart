import 'package:capturepro/app/common/util/exports.dart';
import 'package:flutter/material.dart';

class LoadingIcon extends StatelessWidget {
  final double? size;
  final double? strokeWidth;
  final Color? color;

  const LoadingIcon({Key? key, this.size, this.strokeWidth, this.color})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size ?? 20.w,
      height: size ?? 20.h,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth ?? 2,
        valueColor: AlwaysStoppedAnimation<Color>(
          color ?? AppColors.blue101828,
        ),
      ),
    );
  }
}
