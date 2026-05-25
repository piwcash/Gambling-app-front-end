import 'package:get/get.dart';

class MatchDetailController extends GetxController {
  final RxInt selectedTabIndex = 0.obs;

  final List<String> tabs = const [
    'Overview',
    'Lineups',
    'Statistics',
    'Standings',
  ];

  void onTabTap(int index) {
    if (index < 0 || index >= tabs.length) return;
    selectedTabIndex.value = index;
  }

  bool isTabSelected(int index) => selectedTabIndex.value == index;
}
