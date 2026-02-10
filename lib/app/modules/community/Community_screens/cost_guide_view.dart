import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../community_controller.dart';
import '../community_widgets/cost_guide_widget.dart';


class CostGuideView extends GetView<CommunityController> {
  const CostGuideView({super.key});

  @override
  Widget build(BuildContext context) {
    return const CostGuideContent();
  }
}