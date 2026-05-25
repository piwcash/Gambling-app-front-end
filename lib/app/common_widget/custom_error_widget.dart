import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

class CustomErrorWidget extends StatelessWidget {
  final String? message;

  const CustomErrorWidget({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          message ?? AppStrings.somethingWentWrong,
          style: Get.textTheme.bodyLarge,
        ),
      ),
    );
  }
}
