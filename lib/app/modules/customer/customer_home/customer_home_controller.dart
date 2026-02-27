import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/catergory_model.dart';
import 'package:capturepro/app/models/subcategory_model.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:get/get.dart';
import '../../widgets/custom_loader.dart';

class CustomerHomeController extends GetxController {
  final ApiHelper _apiHelper = ApiHelper.to;
  SubcategoryModel? subcategoryModel;
  CategoryModel? categoryModel;
  RxBool isLoadCategory = false.obs;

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

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  final RxInt sortByIndex = 0.obs;
  final RxInt projectTypeIndex = 0.obs;

  void selectSortBy(int index) {
    sortByIndex.value = index;
  }

  void selectProjectType(int index) {
    projectTypeIndex.value = index;
  }

  // Fetch Category Call
  Future<void> fetchCategories() async {
    try {
      isLoadCategory.value = true;
      update();
      final response = await _apiHelper.getApi(Constants.getCategoryUrl);
      ApiResponse.getResponse(response);
      categoryModel = CategoryModel.fromJson(response.body);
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

  // Fetch Subcategory Call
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
}
