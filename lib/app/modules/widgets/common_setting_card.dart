import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';

class CommonMaterialCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final double elevation;

  const CommonMaterialCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(15),
    this.radius = 15,
    this.elevation = 0.5,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(radius),
      elevation: elevation,
      child: Container(
        width: Get.width,
        
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: AppColors.whiteE9ECED, width: 0),
        ),
        padding: padding,
        child: child,
      ),
    );
  }
}
