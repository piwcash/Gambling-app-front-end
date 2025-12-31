import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:flutter/material.dart';

class CustomScaffold extends StatelessWidget {
  final Widget child;
  final Alignment? alignment;
  const CustomScaffold({super.key, required this.child, this.alignment});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: alignment ?? Alignment.center,
      children: [AppAssets.imagesAuthBg3x.png(), child],
    );
  }
}
