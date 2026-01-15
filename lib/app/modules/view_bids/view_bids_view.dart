import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'view_bids_controller.dart';

class ViewBidsView extends GetView<ViewBidsController> {
  const ViewBidsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ViewBids')),
      body: const Center(child: Text('ViewBids View')),
    );
  }
}
