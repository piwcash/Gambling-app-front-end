import 'package:get/get.dart';

class CustomerHomeController extends GetxController {
  List describesSpaceList = [
    'Cleaned regularly',
    "Needs a deep clean",
    "Post-construction",
  ];

  List petList = ['None', "Dogs", "Cats", "Dogs & Cats"];

  List sortByListing = [
    'Recommended',
    "Price (Lowest)",
    "Price (Highest)",
    "Positive Review (Highest)",
    "Total Review (Highest)",
  ];
  List projectType = [
    'Hourly/ daily rate',
    "Price bidding",
    "In person meeting",
  ];

  final RxInt sortByIndex = 0.obs;
  final RxInt projectTypeIndex = 0.obs;

  void selectSortBy(int index) {
    sortByIndex.value = index;
  }

  void selectProjectType(int index) {
    projectTypeIndex.value = index;
  }
}
