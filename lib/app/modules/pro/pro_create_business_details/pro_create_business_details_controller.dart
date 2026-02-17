import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../models/catergory_model.dart';

class ProCreateBusinessDetailsController extends GetxController {
  TextEditingController businessNameController = TextEditingController();
  TextEditingController serviceAreaController = TextEditingController();
  TextEditingController businessDescriptionController = TextEditingController();
  TextEditingController roleController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController subCategoryController = TextEditingController();

  // 👇 Observable lists for categories
  RxList<Data> categories = <Data>[].obs;

  // 👇 Selected values
  Rx<Data?> selectedCategory = Rx<Data?>(null);

  // 👇 Loading state
  RxBool isLoadingCategories = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  // 👇 Fetch categories from API
  Future<void> fetchCategories() async {
    try {
      isLoadingCategories.value = true;

      // 👇 Replace with your actual API URL
      final url = Uri.parse(
        'https://ankush-dev.parastechnologies.in/capturepro/api/getCategories',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        CategoryModel categoryModel = CategoryModel.fromJson(jsonData);

        if (categoryModel.data != null) {
          categories.value = categoryModel.data!;
        } else {
          Get.snackbar('Error', 'No categories found');
        }
      } else {
        Get.snackbar(
          'Error',
          'Failed to load categories: ${response.statusCode}',
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load categories: $e');
      print('Error fetching categories: $e');
    } finally {
      isLoadingCategories.value = false;
    }
  }

  // 👇 Select category
  void selectCategory(Data? category) {
    selectedCategory.value = category;
    categoryController.text = category?.categoryName ?? '';
  }

  // 👇 Validate form
  bool validateForm() {
    if (businessNameController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter business name');
      return false;
    }
    if (roleController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your role');
      return false;
    }
    if (selectedCategory.value == null) {
      Get.snackbar('Error', 'Please select a category');
      return false;
    }
    if (businessDescriptionController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter business description');
      return false;
    }
    return true;
  }

  @override
  void onClose() {
    businessNameController.dispose();
    serviceAreaController.dispose();
    businessDescriptionController.dispose();
    roleController.dispose();
    categoryController.dispose();
    subCategoryController.dispose();
    super.onClose();
  }
}
