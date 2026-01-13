import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pro_review_and_submit_controller.dart';
import 'pro_review_and_submit_binding.dart';

class ProReviewAndSubmitView extends GetView<ProReviewAndSubmitController> {
  const ProReviewAndSubmitView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ProReviewAndSubmit')),
      body: const Center(child: Text('ProReviewAndSubmit View')),
    );
  }
}
