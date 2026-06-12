import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/data/errors/api_error.dart';
import 'package:sportbetting/app/models/sport_league_model.dart';

class YourFavouriteController extends GetxController {
  final clubFavorites = const [
    FavoriteTeam(name: 'Manchest...', league: 'Premier League'),
    FavoriteTeam(name: 'Arsenal', league: 'Premier League'),
  ];

  final nationalFavorites = const [
    FavoriteTeam(name: 'Manchest...', league: 'National teams'),
    FavoriteTeam(name: 'Manchest...', league: 'National teams'),
  ];
  final ApiHelper _apiHelper = ApiHelper.to;
  String? uploadImag;
  bool isLoadSportLeaue = false;
  SportLeagueModel? sportLeagueModel;
  List<Datas> get sportLeagues => sportLeagueModel?.data?.data ?? <Datas>[];

  // Fetch Sport League  Call
  Future<void> sportLeague() async {
    isLoadSportLeaue = true;
    update();
    try {
      final response = await _apiHelper.getApi(Constants.sportLeagueUrl);
      ApiResponse.getResponse(response);
      sportLeagueModel = SportLeagueModel.fromJson(response.body);
      isLoadSportLeaue = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isLoadSportLeaue = false;
      update();
    }
  }
}

class FavoriteTeam {
  final String name;
  final String league;
  const FavoriteTeam({required this.name, required this.league});
}
