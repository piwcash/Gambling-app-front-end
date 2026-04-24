import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/enums.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/catergory_model.dart';
import 'package:capturepro/app/models/subcategory_model.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/storage/storage.dart';
import '../../../models/active_job_model.dart';
import '../../../models/customer_job_detail_model.dart' as JobDetails;
import '../../../models/pro_business_detail_model.dart' hide Data;
import '../../../models/recent_job_model.dart';
import '../../widgets/custom_loader.dart';

class CustomerHomeController extends GetxController {
  /// ---------------- API HELPER ----------------
  final ApiHelper _apiHelper = ApiHelper.to;

  /// ---------------- MODELS ----------------
  SubcategoryModel? subcategoryModel;
  RecentJobModel? recentJobModel;
  CategoryModel? categoryModel;
  ActiveJobModel? activeJobModel;
  JobDetails.CustomerJobDetailsModel? customerJobDetailsModel;
  TextEditingController cusActiveJobSearch = TextEditingController();
  final RxString activeJobSearchQuery = ''.obs;

  /// Pro business detail model (for profile screen)
  ProBusinessDetailModel? proBusinessDetailModel;

  /// ---------------- LOADING STATES ----------------
  RxBool isLoadCategory = false.obs;
  RxBool isLoadingActiveJobs = false.obs;
  RxBool isLoadingJobDetails = false.obs;
  RxBool isLoadingRecentJobs = false.obs;

  /// ---------------- ACTIVE JOB LIST ----------------
  RxList<Data> activeJobs = <Data>[].obs;
  RxList<CategoryData> categories = <CategoryData>[].obs;
  RxList<RecentJobData> recentJobs = <RecentJobData>[].obs;

  /// ---------------- STATIC LIST DATA ----------------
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

  /// ---------------- SELECTED INDEX ----------------
  final RxInt sortByIndex = 0.obs;
  final RxInt projectTypeIndex = 0.obs;

  @override
  void onInit() {
    fetchCategories();
    super.onInit();
    cusActiveJobSearch.addListener(_onActiveJobSearchChanged);

    if (Storage.getValue(Constants.role) != Roles.pro.name) {
      fetchActiveJobs();
      fetchRecentJobs();
    }
  }

  void _onActiveJobSearchChanged() {
    activeJobSearchQuery.value = cusActiveJobSearch.text.trim().toLowerCase();
  }

  @override
  void onClose() {
    cusActiveJobSearch.removeListener(_onActiveJobSearchChanged);
    cusActiveJobSearch.dispose();
    super.onClose();
  }

  /// ============================================================
  /// ================= CATEGORY GETTERS =========================
  /// ============================================================

  /// Get first 6 categories for home view
  List<CategoryData> get homeDisplayCategories {
    final allCategories = categoryModel?.data ?? [];
    return allCategories.length > 6
        ? allCategories.sublist(0, 6)
        : allCategories;
  }

  /// Get all categories for category view
  List<CategoryData> get allCategories {
    return categoryModel?.data ?? [];
  }

  /// Check if categories are available
  bool get hasCategories => (categoryModel?.data?.isNotEmpty ?? false);

  /// ============================================================
  /// ================= ACTIVE JOB GETTERS =======================
  /// ============================================================

  /// Check if active jobs are available
  bool get hasActiveJobs => homeDisplayActiveJobs.isNotEmpty;

  /// Get first 2 active jobs for home view
  List<Data> get homeDisplayActiveJobs {
    final query = activeJobSearchQuery.value;
    final filteredJobs = query.isEmpty
        ? activeJobs
        : activeJobs.where((job) {
            final title = (job.title ?? '').toLowerCase();
            return title.contains(query);
          }).toList();

    return filteredJobs.length > 2 ? filteredJobs.sublist(0, 2) : filteredJobs;
  }

  /// Get all active jobs
  List<Data> get allActiveJobs => activeJobs;

  /// ============================================================
  /// ================= RECENT JOB GETTERS =======================
  /// ============================================================

  /// Check if recent jobs data exists
  bool get hasRecentJobs => recentJobs.isNotEmpty;

  /// ============================================================
  /// ================= SORT SELECTION ==========================
  /// ============================================================

  void selectSortBy(int index) {
    sortByIndex.value = index;
    update();
  }

  void selectProjectType(int index) {
    projectTypeIndex.value = index;
    update();
  }

  /// ============================================================
  /// ================= RECENT JOB API (GET) ====================
  /// ============================================================

  Future<void> fetchRecentJobs() async {
    try {
      isLoadingRecentJobs.value = true;
      update();

      final response = await _apiHelper.getApi(Constants.getRecentJobViewUrl);

      ApiResponse.getResponse(response);

      recentJobModel = RecentJobModel.fromJson(response.body);
      recentJobs.value = recentJobModel?.data ?? [];
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadingRecentJobs.value = false;
      update();
    }
  }

  /// ============================================================
  /// ================= RECENT JOB API (DELETE) ==================
  /// ============================================================

  Future<void> deleteRecentJobByUserId(int userId) async {
    try {
      CustomLoaders.showLoading();
      update();

      final response = await _apiHelper.postApi(
        Constants.deleteProfileViewUrl,
        {'user_id': userId},
      );

      ApiResponse.getResponse(response);

      recentJobs.removeWhere((job) => job.user?.id == userId);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  /// ============================================================
  /// ================= PRO BUSINESS DETAIL API ==================
  /// ============================================================

  Future<void> proBusinessDetail(int userId) async {
    try {
      CustomLoaders.showLoading();
      update();

      final response = await _apiHelper.postApi(
        Constants.proBusinessDetailUrl,
        {'user_id': userId},
      );

      ApiResponse.getResponse(response);
      proBusinessDetailModel = ProBusinessDetailModel.fromJson(response.body);
      CustomLoaders.closeDialog();

      Get.toNamed(Routes.CUSTOMER_PROS_DETAIL, arguments: {'user_id': userId});
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  /// ============================================================
  /// ========== ADD PROFILE VIEW + PRO DETAIL (2 APIs) ===========
  /// ============================================================

  /// When user taps pro image/name:
  /// 1) Add profile view API (user_id)
  /// 2) Pro business detail API (user_id)
  /// 3) Navigate to pro detail page
  Future<void> openProProfileFromBid(int userId) async {
    try {
      CustomLoaders.showLoading();
      update();

      // 1) Add profile view API
      // NOTE: Replace Constants.addProfileViewUrl with your actual constant if different.
      await _apiHelper.postApi(Constants.addProfileViewUrl, {
        'user_id': userId,
      });

      // 2) Pro business detail API
      final response = await _apiHelper.postApi(
        Constants.proBusinessDetailUrl,
        {'user_id': userId},
      );

      ApiResponse.getResponse(response);
      proBusinessDetailModel = ProBusinessDetailModel.fromJson(response.body);

      CustomLoaders.closeDialog();

      // 3) Navigate
      Get.toNamed(Routes.CUSTOMER_PROS_DETAIL, arguments: {'user_id': userId});
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  /// ============================================================
  /// ================= CATEGORY API =============================
  /// ============================================================

  Future<void> fetchCategories() async {
    try {
      isLoadCategory.value = true;
      update();

      final response = await _apiHelper.getApi(Constants.getCategoryUrl);

      ApiResponse.getResponse(response);

      categoryModel = CategoryModel.fromJson(response.body);
      categories.value = categoryModel?.data ?? [];
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadCategory.value = false;
      update();
    }
  }

  Future<void> refreshCategories() async {
    await fetchCategories();
  }

  Future<void> fetchSubCategories(String? categoryName) async {
    try {
      CustomLoaders.showLoading();
      update();

      final response = await _apiHelper.postApi(Constants.subCategoryUrl, {
        'category': categoryName,
      });

      CustomLoaders.closeDialog();

      ApiResponse.getResponse(response);

      subcategoryModel = SubcategoryModel.fromJson(response.body);

      Get.toNamed(Routes.CUSTOMER_SUB_CATEGORYVIEW);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  /// ============================================================
  /// ================= ACTIVE JOB API (POST) ====================
  /// ============================================================

  Future<void> fetchActiveJobs() async {
    try {
      isLoadingActiveJobs.value = true;
      update();

      final response = await _apiHelper.postApi(Constants.getActiveJobsUrl, {});

      ApiResponse.getResponse(response);

      activeJobModel = ActiveJobModel.fromJson(response.body);
      activeJobs.value = activeJobModel?.data ?? [];
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadingActiveJobs.value = false;
      update();
    }
  }

  Future<void> refreshActiveJobs() async {
    await fetchActiveJobs();
  }

  /// ============================================================
  /// ================= JOB DETAILS API (POST) ===================
  /// ============================================================

  Future<void> fetchJobDetails(int jobId) async {
    try {
      CustomLoaders.showLoading();
      update();

      final response = await _apiHelper.postApi(
        Constants.getCustomerJobDetailsUrl,
        {'job_id': jobId},
      );

      ApiResponse.getResponse(response);

      customerJobDetailsModel = JobDetails.CustomerJobDetailsModel.fromJson(
        response.body,
      );

      CustomLoaders.closeDialog();
      Get.toNamed(Routes.CUSTOMER_ACTIVE_JOB_DETAILS_VIEW);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  /// ============================================================
  /// ================= JOB DETAILS HELPERS ======================
  /// ============================================================

  JobDetails.Data? get jobDetailsData => customerJobDetailsModel?.data;
  List<JobDetails.Bid> get jobBids => jobDetailsData?.bids ?? [];
  int get bidsCount => jobDetailsData?.bidsCount ?? 0;
  bool get hasBids => bidsCount > 0;
  List<dynamic> get jobFiles => jobDetailsData?.files ?? [];

  JobDetails.Bid? getBidById(int bidId) {
    try {
      return jobBids.firstWhere((bid) => bid.id == bidId);
    } catch (e) {
      return null;
    }
  }

  List<JobDetails.Agreement> getAgreementsForBid(int bidId) {
    final bid = getBidById(bidId);
    return bid?.agreements ?? [];
  }

  JobDetails.User? getUserFromBid(int bidId) {
    final bid = getBidById(bidId);
    return bid?.user;
  }

  List<JobDetails.Bid> getActiveBids() {
    return jobBids.where((bid) => bid.status == 1).toList();
  }

  int getPendingAgreementsCount(int bidId) {
    final agreements = getAgreementsForBid(bidId);
    return agreements.where((agreement) => agreement.requestStatus == 0).length;
  }
}
