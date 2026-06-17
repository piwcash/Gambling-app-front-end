import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/common_widget/custome_loader.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/match_detail_model.dart';
import 'package:sportbetting/app/models/player_lineup_model.dart';
import 'package:sportbetting/app/models/standing_model.dart';
import 'package:sportbetting/app/models/statistic_model.dart';
import 'package:sportbetting/app/routes/app_pages.dart';

class MatchDetailController extends GetxController {
  final RxInt selectedTabIndex = 0.obs;
  final ApiHelper _apiHelper = ApiHelper.to;
  MatchDetailModel? matchDetailModel;
  PlayerLineUpModel? playerLineUpModel;
  StandingModel? standingModel;
  StatisticModel? statisticModel;

  bool isTabSelected(int index) => selectedTabIndex.value == index;
  bool isLineUp = false;
  bool isStanding = false;
  bool isStatistic = false;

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

  // Match Details
  Future<void> matchDetails({String? id}) async {
    if (id == null || id.trim().isEmpty) return;
    selectedTabIndex.value = 0;
    CustomLoaders.showLoading();
    update();
    try {
      final response = await _apiHelper.getApi(
        '${Constants.fixtureDetailUrl}/$id',
      );
      ApiResponse.getResponse(response);
      matchDetailModel = MatchDetailModel.fromJson(response.body);
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.MATCH_DETAIL);
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Player LineUp
  Future<void> lineUpCall({String? id}) async {
    isLineUp = true;
    update();
    try {
      final response = await _apiHelper.getApi('${Constants.lineUpUrl}/$id');
      ApiResponse.getResponse(response);
      playerLineUpModel = PlayerLineUpModel.fromJson(response.body);
      isLineUp = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isLineUp = false;
      update();
    }
  }

  // Standing Call
  Future<void> standingCall({String? id}) async {
    isStanding = true;
    update();
    try {
      final response = await _apiHelper.getApi('${Constants.standingUrl}/$id');
      ApiResponse.getResponse(response);
      standingModel = StandingModel.fromJson(response.body);
      isStanding = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isStanding = false;
      update();
    }
  }

  // Statistic Call
  Future<void> statisticCall({String? id}) async {
    isStatistic = true;
    update();
    try {
      final response = await _apiHelper.getApi('${Constants.statisticUrl}/$id');
      ApiResponse.getResponse(response);
      statisticModel = StatisticModel.fromJson(response.body);
      isStatistic = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isStatistic = false;
      update();
    }
  }
}
