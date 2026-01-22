import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pro_notification_controller.dart';

class ProNotificationView extends GetView<ProNotificationController> {
  const ProNotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ProNotification')),
      body: const Center(child: Text('ProNotification View')),
    );
  }
}
