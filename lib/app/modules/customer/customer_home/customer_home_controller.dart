import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/catergory_model.dart';
import 'package:capturepro/app/models/subcategory_model.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:get/get.dart';
import '../../../models/active_job_model.dart';
import '../../../models/customer_job_detail_model.dart' as JobDetails;
import '../../widgets/custom_loader.dart';

class CustomerHomeController extends GetxController {
  /// ---------------- API HELPER ----------------
  final ApiHelper _apiHelper = ApiHelper.to;

  /// ---------------- MODELS ----------------
  SubcategoryModel? subcategoryModel;
  CategoryModel? categoryModel;
  ActiveJobModel? activeJobModel;
  JobDetails.CustomerJobDetailsModel? customerJobDetailsModel;

  /// ---------------- LOADING STATES ----------------
  RxBool isLoadCategory = false.obs;
  RxBool isLoadingActiveJobs = false.obs;
  RxBool isLoadingJobDetails = false.obs;

  /// ---------------- ACTIVE JOB LIST ----------------
  RxList<Data> activeJobs = <Data>[].obs;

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
    super.onInit();
    fetchCategories();
    fetchActiveJobs();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  /// ---------------- SORT SELECTION ----------------
  void selectSortBy(int index) {
    sortByIndex.value = index;
    update();
  }

  void selectProjectType(int index) {
    projectTypeIndex.value = index;
    update();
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
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadCategory.value = false;
      update();
    }
  }

  /// ---------------- FETCH SUBCATEGORY ----------------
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

      // Active jobs is POST method
      final response = await _apiHelper.postApi(
        Constants.getActiveJobsUrl,
        {
          // Add required params here if backend needs them
          // e.g. 'status': 'active',
        },
      );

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

  /// ---------------- PULL TO REFRESH ----------------
  Future<void> refreshActiveJobs() async {
    await fetchActiveJobs();
  }

  /// ============================================================
  /// ================= JOB DETAILS API (POST) ===================
  /// ============================================================

  Future<void> fetchJobDetails(int jobId) async {
    try {
      isLoadingJobDetails.value = true;
      update();

      final response = await _apiHelper.postApi(
        Constants.getCustomerJobDetailsUrl, // Add this URL constant to your Constants file
        {
          'job_id': jobId,
          // Add any other required params here
        },
      );

      ApiResponse.getResponse(response);

      customerJobDetailsModel = JobDetails.CustomerJobDetailsModel.fromJson(response.body);

      // Optionally navigate to details page
      // Get.toNamed(Routes.JOB_DETAILS);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      
      isLoadingJobDetails.value = false;
      update();
    }
  }

  /// ---------------- HELPER GETTERS FOR JOB DETAILS ----------------

  /// Get job details data
  JobDetails.Data? get jobDetailsData => customerJobDetailsModel?.data;

  /// Get bids for current job
  List<JobDetails.Bid> get jobBids => jobDetailsData?.bids ?? [];

  /// Get bids count
  int get bidsCount => jobDetailsData?.bidsCount ?? 0;

  /// Check if job has any bids
  bool get hasBids => bidsCount > 0;

  /// Get job files
  List<dynamic> get jobFiles => jobDetailsData?.files ?? [];

  /// Get specific bid by ID
  JobDetails.Bid? getBidById(int bidId) {
    try {
      return jobBids.firstWhere((bid) => bid.id == bidId);
    } catch (e) {
      return null;
    }
  }

  /// Get agreements for a specific bid
  List<JobDetails.Agreement> getAgreementsForBid(int bidId) {
    final bid = getBidById(bidId);
    return bid?.agreements ?? [];
  }

  /// Get user details from a bid
  JobDetails.User? getUserFromBid(int bidId) {
    final bid = getBidById(bidId);
    return bid?.user;
  }

  /// Get active bids (status == 1, for example)
  List<JobDetails.Bid> getActiveBids() {
    return jobBids.where((bid) => bid.status == 1).toList();
  }

  /// Get pending agreements count for a bid
  int getPendingAgreementsCount(int bidId) {
    final agreements = getAgreementsForBid(bidId);
    return agreements.where((agreement) => agreement.requestStatus == 0).length;
  }
}