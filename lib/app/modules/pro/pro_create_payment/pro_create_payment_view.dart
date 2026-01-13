import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pro_create_payment_controller.dart';
import 'pro_create_payment_binding.dart';

class ProCreatePaymentView extends GetView<ProCreatePaymentController> {
  const ProCreatePaymentView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ProCreatePayment')),
      body: const Center(child: Text('ProCreatePayment View')),
    );
  }
}
