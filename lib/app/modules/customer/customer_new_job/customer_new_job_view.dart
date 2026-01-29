import 'package:capturepro/app/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'customer_new_job_controller.dart';

class CustomerNewJobView extends GetView<CustomerNewJobController> {
  const CustomerNewJobView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(child: const Center(child: Text('CustomerNewJob View'))),
    );
  }
}
