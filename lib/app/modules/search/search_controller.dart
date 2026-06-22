import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:sportbetting/app/data/api_helper.dart';
import 'package:sportbetting/app/data/api_response.dart';
import 'package:sportbetting/app/models/search_team_model.dart';
import '../../constants/app_colors.dart';
import '../../data/errors/api_error.dart';

class SearchNavController extends GetxController {
  final ApiHelper _apiHelper = ApiHelper.to;
  final TextEditingController searchController = TextEditingController();
  SearchTeamModel? searchTeamModel;
  bool isLoadSearch = false;
  String searchQuery = '';

  List<Data> get filteredLeagues {
    final leagues = searchTeamModel?.data ?? <Data>[];
    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return leagues;

    return leagues.where((league) {
      final name = league.name?.toLowerCase() ?? '';
      final shortCode = league.shortCode?.toLowerCase() ?? '';
      return name.contains(query) || shortCode.contains(query);
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    searchTeam();
  }

  void onSearchChanged(String value) {
    searchQuery = value;
    update();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  // Search Team Call
  Future<void> searchTeam({String? name}) async {
    isLoadSearch = true;
    update();
    try {
      final response = await _apiHelper.getApi(Constants.searchTeamUrl);
      ApiResponse.getResponse(response);
      searchTeamModel = SearchTeamModel.fromJson(response.body);
      isLoadSearch = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message, colorText: AppColors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(), colorText: AppColors.white);
    } finally {
      isLoadSearch = false;
      update();
    }
  }
}
