import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'view_bids_controller.dart';
import 'view_bids_binding.dart';

class ViewBidsView extends GetView<ViewBidsController> {
  const ViewBidsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ViewBids')),
      body: const Center(child: Text('ViewBids View')),
    );
  }
}
