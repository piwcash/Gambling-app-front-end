import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/camera_helper.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/community_post_detail_model.dart';
import 'package:capturepro/app/models/pro_post_list_model.dart';
import 'package:capturepro/app/models/question_listing_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_pages.dart';
import '../widgets/custom_loader.dart';

class CommunityController extends GetxController
    implements CameraOnCompleteListener {
  // Main tabs
  final List<String> tabs = ['Projects', 'Q&A', 'Pro Spotlight', 'Cost Guide'];
  final selectedTab = 0.obs;
  late CameraHelper cameraHelper;
  ProPostListingModel? customerPostListModel;
  bool isLoadPost = false;
  final ApiHelper _apiHelper = ApiHelper.to;
  CommunityPostDetailModel? communityPostDetailModel;
  bool isLoadQuestion = false;
  QuestiongListingModel? questiongListingModel;
  TextEditingController askTheCommunity = TextEditingController();
  String? questionCategory;
  final Map<int, TextEditingController> answer = {};
  // Get controller for a question; create if it doesn't exist
  TextEditingController getController(int questionId) {
    if (!answer.containsKey(questionId)) {
      answer[questionId] = TextEditingController();
    }
    return answer[questionId]!;
  }

  // Sub tabs for Projects
  final selectedProjectTabIndex = 0.obs;
  final selectedQnaTabIndex = 0.obs;

  // Sub tabs for Pro Spotlight (NEW)
  final List<String> spotlightSubTabs = [
    'Near You',
    'Kitchen',
    'Roofing',
    'Pavers',
    'Solar',
  ];
  final selectedSpotlightTabIndex = 0.obs;

  // Pro Spotlight data (NEW)
  final List<Map<String, dynamic>> _allPros = [
    {
      'id': 1,
      'name': 'Daniel M, Builders',
      'category': 'Kitchen & Bath Remodeling',
      'rating': 4.5,
      'reviews': 89,
      'location': 'Los Angeles, CA',
      'isFeatured': true,
      'badges': ['Fast Response', 'Fair Pricing'],
      'avatar': 'assets/images/sample.png',
      'recentWork': [
        'assets/images/sample.png',
        'assets/images/sample.png',
        'assets/images/sample.png',
      ],
    },
    {
      'id': 2,
      'name': 'Apex Roofing Solutions',
      'category': 'Roofing & Exterior',
      'rating': 4.5,
      'reviews': 89,
      'location': 'Los Angeles, CA',
      'isFeatured': false,
      'badges': [],
      'avatar': 'assets/images/sample.png',
      'recentWork': [
        'assets/images/sample.png',
        'assets/images/sample.png',
        'assets/images/sample.png',
      ],
    },
  ];

  // Cost Guide / Community Guidelines data
  final Map<String, dynamic> communityGuidelines = {
    'title': 'Community Guidelines',
    'subtitle': 'Keep Capture Pro safe, professional, and useful for everyone',
    'strictlyProhibited': [
      {
        'title': 'No off-platform payments',
        'description':
            'All payments must go through Capture Pro for your protection',
      },
      {
        'title': 'No sharing contact information',
        'description':
            'Phone numbers, emails, or "text me" requests are not allowed',
      },
      {
        'title': 'No spam or self-promotion',
        'description': 'Community posts should be helpful, not advertisements',
      },
      {
        'title': 'No harassment or abuse',
        'description':
            'Treat everyone with respect — pros and homeowners alike',
      },
    ],
    'encouraged': [
      {
        'title': 'Share completed projects',
        'description': 'Before/after photos help homeowners make decisions',
      },
      {
        'title': 'Answer questions honestly',
        'description': 'Share your expertise to educate homeowners',
      },
      {
        'title': 'Provide realistic expectations',
        'description': 'Help set proper timelines and budget expectations',
      },
      {
        'title': 'Keep conversations job-focused',
        'description': 'This isn’t social media — keep it professional',
      },
    ],
    'autoModeration': [
      'Phone number',
      'Email address',
      '"Text me" / "Call me"',
      'External payment links',
    ],
    //     'rulesMatter': [
    //   {
    //     'title': 'For Homeowner ',
    //     'description': 'Payment protection, verified pros, dispute resolution, and quality guarantees',
    //   },
    //       {
    //   'title': 'For Pros:',
    //   'description':'Secure payments, milestone protection, reputation building, and lead quality',
    // },
    // {
    // 'title': 'For Everyone:',
    // 'description': 'Trust, transparency, and a professional environment for construction decisions',
    // }]
  };

  @override
  void onInit() {
    super.onInit();
    customerPostList();
    questionListing();
    cameraHelper = CameraHelper(this);
  }

  @override
  void onClose() {
    answer.forEach((key, controller) => controller.dispose());
    super.onClose();
  }

  @override
  void onSuccessFile(String file, String fileType, String thumbnail) {
    if (fileType == "license") {}
  }

  void changeTab(int index) {
    selectedTab.value = index;
    update(['mainTabs']);
  }

  void setSelectedProjectTab(int index, {String? category}) {
    selectedProjectTabIndex.value = index;
    update(['projectSubTabs', 'projectsList']);
    questionCategory = category;
    questionListing(type: category);
    customerPostList(catetory: category);
  }

  void setSelectedQnaTab(int index) {
    selectedQnaTabIndex.value = index;
    update(['qnaSubTabs', 'questionsList']);
  }

  // Spotlight tab selection (NEW)
  void setSelectedSpotlightTab(int index) {
    selectedSpotlightTabIndex.value = index;
    update(['spotlightSubTabs', 'prosList']);
  }

  // Filter pros for Spotlight (NEW)
  List<Map<String, dynamic>> getFilteredPros() {
    final selectedCategory = spotlightSubTabs[selectedSpotlightTabIndex.value];

    // "Near You" = show all (since we don't have geo in mock data)
    if (selectedCategory == 'Near You') {
      return _allPros;
    }

    // Very basic match based on category string
    return _allPros.where((pro) {
      final proCategory = (pro['category'] ?? '').toString();
      return proCategory.toLowerCase().contains(selectedCategory.toLowerCase());
    }).toList();
  }

  // Community post listing
  Future<void> customerPostList({String? catetory}) async {
    isLoadPost = true;
    update();
    try {
      update();
      final response = await _apiHelper.postApi(Constants.customerPostListUrl, {
        "category": catetory?.toLowerCase() ?? "all",
      });
      ApiResponse.getResponse(response);
      customerPostListModel = ProPostListingModel.fromJson(response.body);
      isLoadPost = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadPost = false;
      update();
    }
  }

  Future<void> communityPostDetail({int? id}) async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(
        Constants.communityPostDetailUrl,
        {"id": id},
      );
      ApiResponse.getResponse(response);
      communityPostDetailModel = CommunityPostDetailModel.fromJson(
        response.body,
      );
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.COMMUNITY_POST_DETAIL_VIEW);
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  Future<void> questionListing({String? type}) async {
    try {
      isLoadQuestion = true;
      update();
      final response = await _apiHelper.postApi(Constants.questionListingUrl, {
        "type": type ?? "home",
      });
      ApiResponse.getResponse(response);
      questiongListingModel = QuestiongListingModel.fromJson(response.body);
      isLoadQuestion = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadQuestion = false;
      update();
    }
  }

  // Community Post Like Call
  Future<void> postLike({String? communityID, int? projectId}) async {
    try {
      final response = await _apiHelper.postApi(Constants.postLikeUrl, {
        "community_post_id": communityID,
      });
      ApiResponse.getResponse(response);
      _setProjectLikeValue(projectId, isLiked: 1, countDelta: 1);
      update(['projectsList']);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // Community Post Like Call
  Future<void> postUnLike({String? communityID, int? projectId}) async {
    try {
      final response = await _apiHelper.postApi(Constants.postUnLikeUrl, {
        "community_post_id": communityID,
      });
      ApiResponse.getResponse(response);
      _setProjectLikeValue(projectId, isLiked: 0, countDelta: -1);
      update(['projectsList']);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void _setProjectLikeValue(
    int? projectId, {
    required int isLiked,
    required int countDelta,
  }) {
    if (projectId == null) return;
    final projects = customerPostListModel?.data;
    if (projects == null || projects.isEmpty) return;
    final projectIndex = projects.indexWhere(
      (project) => project.id == projectId,
    );
    if (projectIndex == -1) return;
    final project = projects[projectIndex];
    project.isLike = isLiked;
    final currentLikesCount = project.likesCount ?? 0;
    final updatedLikesCount = currentLikesCount + countDelta;
    project.likesCount = updatedLikesCount < 0 ? 0 : updatedLikesCount;
  }

  // Like Question Call
  Future<void> likeQuestion({String? questionId, int? projectId}) async {
    try {
      final response = await _apiHelper.postApi(Constants.likeQuestionPostUrl, {
        "question_post_id": questionId,
      });
      ApiResponse.getResponse(response);
      _setQuestionLikeValue(projectId, isLiked: 1, countDelta: 1);
      update(['questionsList']);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // UnLike Question Call
  Future<void> unLikeQuestion({String? questionId, int? projectId}) async {
    try {
      final response = await _apiHelper.postApi(
        Constants.unLikeQuestionPostUrl,
        {"question_post_id": questionId},
      );
      ApiResponse.getResponse(response);
      _setQuestionLikeValue(projectId, isLiked: 0, countDelta: -1);
      update(['questionsList']);
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void _setQuestionLikeValue(
    int? questionId, {
    required int isLiked,
    required int countDelta,
  }) {
    if (questionId == null) return;
    final questions = questiongListingModel?.data;
    if (questions == null || questions.isEmpty) return;

    final questionIndex = questions.indexWhere((q) => q.id == questionId);
    if (questionIndex == -1) return;

    final question = questions[questionIndex];
    question.isLike = isLiked;
    final currentLikesCount = question.likesCount ?? 0;
    final updatedLikesCount = currentLikesCount + countDelta;
    question.likesCount = updatedLikesCount < 0 ? 0 : updatedLikesCount;
  }

  // Community Add Q&A
  Future<void> askTheCommunityCall() async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.addQuestionUrl, {
        "question": askTheCommunity.text.trim(),
        "category": "home",
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      askTheCommunity.clear();
      questionListing();
      Get.back();
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      CustomLoaders.closeDialog();
      update();
    }
  }

  // Add Question Call
  Future<void> addAnswerCall({int? questionID}) async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.addAnswerUrl, {
        "question_post_id": questionID,
        "answers": answer[questionID]?.text,
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      answer[questionID]?.clear();
      update();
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
