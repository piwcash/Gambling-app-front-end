import 'package:get/get.dart';

class CommunityController  extends GetxController{
  final selectedTab = 0.obs;

  final tabs = ["Projects", "Q&A", "Pro Spotlight", "Cost Guide"];
  final subTabs = ["Near You", "Kitchen", "Roofing", "Pavers","Solar"];

  void changeTab(int index) {
    selectedTab.value = index;
  }
}