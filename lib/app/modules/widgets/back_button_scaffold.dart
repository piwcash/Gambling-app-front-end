import 'package:capturepro/app/modules/widgets/custom_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BackButtonScaffold extends StatelessWidget {
  final Widget child;
  final Color backgroundColor;

  const BackButtonScaffold({
    super.key,
    required this.child,
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        leadingWidth: 0,
        title: const CustomBackButton(),
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: false,
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: child,
        ),
      ),
    );
  }
}
