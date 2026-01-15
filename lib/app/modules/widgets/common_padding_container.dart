import 'package:capturepro/app/common/util/exports.dart';
import 'package:flutter/material.dart';

class CommonPaddingContainer extends StatelessWidget {
  final Widget child;
  final double? top;
  final double? right;
  final double? bottom;
  final double? left;
  final EdgeInsetsGeometry? padding;

  const CommonPaddingContainer({
    super.key,
    required this.child,
    this.top,
    this.right,
    this.bottom,
    this.left,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          padding ??
          EdgeInsets.only(
            top: (top ?? 0).h,
            right: (right ?? 20).w,
            bottom: (bottom ?? 0).h,
            left: (left ?? 20).w,
          ),
      child: child,
    );
  }
}
