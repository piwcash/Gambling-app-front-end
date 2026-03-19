import 'package:capturepro/app/modules/pro/pro_chat/pro_recent_chat_view.dart';
import 'package:capturepro/app/modules/pro/pro_home/pro_home_view.dart';
import 'package:capturepro/socket/socket_helper.dart';
import 'package:get/get.dart';
import '../../common_notification/pro_notification_controller.dart';
import '../pro_agreement/pro_agreement_listing_view.dart';
import '../pro_bids/pro_bid_screen/pro_accept_bid_list_view.dart';
import '../pro_setting/pro_setting_view.dart';

class ProBottomNavbarController extends GetxController {
  final selectedIndex = 0.obs;

  @override
  void onInit() {
    SocketHelper().initSocket();
    Get.put(ProNotificationController()).getNotificationList();
    super.onInit();
  }

  void changeIndex(int index) async {
    selectedIndex.value = index;
  }

  final pages = [
    ProHomeView(),
    ProAcceptBidListView(),
    ProRecentChatView(),
    ProAgreementListingView(),
    ProSettingView(),
  ];
}
