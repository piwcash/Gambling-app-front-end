import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/catergory_model.dart';
import 'package:capturepro/app/models/subcategory_model.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:get/get.dart';
import '../../../models/active_job_model.dart';
import '../../widgets/custom_loader.dart';

class CustomerHomeController extends GetxController {
  /// ---------------- API HELPER ----------------
  final ApiHelper _apiHelper = ApiHelper.to;

  /// ---------------- MODELS ----------------
  SubcategoryModel? subcategoryModel;
  CategoryModel? categoryModel;
  ActiveJobModel? activeJobModel;

  /// ---------------- LOADING STATES ----------------
  RxBool isLoadCategory = false.obs;
  RxBool isLoadingActiveJobs = false.obs;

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
}