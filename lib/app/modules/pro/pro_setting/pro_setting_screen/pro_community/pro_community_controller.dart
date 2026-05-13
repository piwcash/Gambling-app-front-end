import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/camera_helper.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/community_post_detail_model.dart';
import 'package:capturepro/app/models/pro_post_list_model.dart';
import 'package:capturepro/app/models/pro_spotlight_model.dart';
import 'package:capturepro/app/models/question_listing_model.dart';
import 'package:capturepro/app/routes/app_pages.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import '../../../../../common/storage/storage.dart';
import '../../../../widgets/custom_loader.dart';

class ProCommunityController extends GetxController
    implements CameraOnCompleteListener {
  // Main tabs
  final List<String> tabs = ['Projects', 'Q&A', 'Pro Spotlight', 'Cost Guide'];
  final selectedTab = 0.obs;

  final ApiHelper _apiHelper = ApiHelper.to;
  TextEditingController title = TextEditingController();
  TextEditingController categorys = TextEditingController();
  TextEditingController location = TextEditingController();
  TextEditingController amount = TextEditingController();
  TextEditingController completedAt = TextEditingController();
  TextEditingController askTheCommunity = TextEditingController();
  final Map<int, TextEditingController> answer = {};
  TextEditingController getController(int questionId) {
    if (!answer.containsKey(questionId)) {
      answer[questionId] = TextEditingController();
    }
    return answer[questionId]!;
  }

  late CameraHelper cameraHelper;
  final formKey = GlobalKey<FormState>();
  String? uploadImag;
  String? updateImages;
  ProPostListingModel? proPostListingModel;
  bool isLoadPost = false;
  bool isLoadQuestion = false;
  QuestiongListingModel? questiongListingModel;
  CommunityPostDetailModel? communityPostDetailModel;
  ProSpotLightModel? proSpotLightModel;
  String? questionCategory;
  bool isLoadSpotLight = false;
  final selectedProjectTabIndex = 0.obs;
  final selectedQnaTabIndex = 0.obs;
  final selectedSpotlightTabIndex = 0.obs;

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
  };

  @override
  void onInit() {
    super.onInit();
    postListingCall();
    questionListing();
    spotlightListCall();
    cameraHelper = CameraHelper(this);
  }

  @override
  void onClose() {
    answer.forEach((key, controller) => controller.dispose());
    super.onClose();
  }

  @override
  void onSuccessFile(String file, String fileType, String thumbnail) {
    uploadImag = file;
    update(['uploadPostImage']);
  }

  void changeTab(int index) {
    selectedTab.value = index;
    update(['mainTabs']);
  }

  void setSelectedProjectTab(int index, {String? category}) {
    selectedProjectTabIndex.value = index;
    postListingCall(catetory: category);
  }

  void setSelectedQnaTab(int index) {
    selectedQnaTabIndex.value = index;
    update(['qnaSubTabs', 'questionsList']);
  }

  void setSelectedSpotlightTab(int index, {String? categories}) {
    selectedSpotlightTabIndex.value = index;
    spotlightListCall(
      catetory: categories == "near you" ? "nearyou" : categories,
    );
    update(['spotlightSubTabs', 'prosList']);
  }

  bool validateForm() {
    return formKey.currentState?.validate() ?? false;
  }

  void updateQuestionCategory(int index, {String? category}) {
    selectedProjectTabIndex.value = index;
    questionCategory = category;
    questionListing(type: category);
    update(['projectSubTabs', 'projectsList']);
  }

  // Upload community post
  Future<void> communityPostCall() async {
    try {
      CustomLoaders.showLoading();
      String token = Storage.getValue(Constants.token);
      Dio dio = Dio();
      FormData formData = FormData.fromMap({
        "photos[]": uploadImag!.isNotEmpty
            ? await MultipartFile.fromFile(
                uploadImag!,
                filename: uploadImag!.split('/').last,
              )
            : "",
        "title": title.text,
        "category": categorys.text,
        "amount": amount.text,
        "complete_at": completedAt.text,
        "location": location.text,
        "latitude": "78.343134",
        "longitude": "74.343134",
      });
      await dio.post(
        "${Constants.baseUrl}${Constants.addCommunityPostUrl}",
        data: formData,
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      CustomLoaders.closeDialog();
      clearPostData();
      postListingCall();
      Get.back();
      update();
    } on DioException catch (e) {
      CustomLoaders.closeDialog();
      Get.snackbar(
        "Error",
        e.response?.data.toString() ?? e.message ?? "Error",
      );
    } catch (e) {
      CustomLoaders.closeDialog();
      Get.snackbar("Error", e.toString());
    }
  }

  // Delete community post
  Future<void> deleteCommunityPost(int? id) async {
    CustomLoaders.showLoading();
    try {
      final response = await _apiHelper.postApi(Constants.deleteCommunityPost, {
        "community_post_id": id,
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      postListingCall(catetory: "home");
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

  // Post Listing Call
  Future<void> postListingCall({String? catetory}) async {
    try {
      isLoadPost = true;
      update();
      final response = await _apiHelper.postApi(Constants.proPostListUrl, {
        "category": catetory?.toLowerCase() ?? "all",
      });
      ApiResponse.getResponse(response);
      proPostListingModel = ProPostListingModel.fromJson(response.body);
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

  // Post Details Community
  Future<void> communityPostDetail({int? id}) async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(
        Constants.proCommunityPostDetailUrl,
        {"id": id},
      );
      ApiResponse.getResponse(response);
      communityPostDetailModel = CommunityPostDetailModel.fromJson(
        response.body,
      );
      CustomLoaders.closeDialog();
      Get.toNamed(Routes.PRO_POST_DETAIL_VIEW);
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

  // Community Add Q&A
  Future<void> askTheCommunityCall() async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.addQuestionUrl, {
        "question": askTheCommunity.text.trim(),
        "category": questionCategory ?? "home",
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

  // Question Listing Call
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

  // Community Delete Q&A
  Future<void> deleteQuestion() async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.deleteQuestionUrl, {
        "question_id": "",
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      askTheCommunity.clear();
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

  // Community Edit/Update Q&A
  Future<void> editQuestion() async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.editQuestionUrl, {
        "question_id": "",
        "question": "",
        "category": "",
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
      askTheCommunity.clear();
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

  // Update and Edit Community Post
  Future<void> updateCommunityPost({String? postID}) async {
    try {
      CustomLoaders.showLoading();
      String token = Storage.getValue(Constants.token);
      Dio dio = Dio();
      FormData formData = FormData.fromMap({
        "photos[]": uploadImag != null
            ? await MultipartFile.fromFile(
                uploadImag!,
                filename: uploadImag!.split('/').last,
              )
            : "",
        "community_post_id": postID ?? "",
        "title": title.text,
        "category": categorys.text,
        "amount": amount.text,
        "complete_at": completedAt.text,
        "location": location.text,
        "latitude": "78.343134",
        "longitude": "74.343134",
      });
      await dio.post(
        "${Constants.baseUrl}${Constants.proEditCommunityPostUrl}",
        data: formData,
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      CustomLoaders.closeDialog();
      Get.back();
      clearPostData();
      Get.back();
      postListingCall();

      update();
    } on DioException catch (e) {
      CustomLoaders.closeDialog();
      Get.snackbar(
        "Error",
        e.response?.data.toString() ?? e.message ?? "Error",
      );
    } catch (e) {
      CustomLoaders.closeDialog();
      Get.snackbar("Error", e.toString());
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
    final projects = proPostListingModel?.data;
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

  // Add Answer Call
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
      questionListing(type: questionCategory ?? "home");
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

  // Pro SpotLight Call
  Future<void> spotlightListCall({String? catetory}) async {
    try {
      isLoadSpotLight = true;
      update();
      final response = await _apiHelper.postApi(Constants.proSpotlightUrl, {
        "category": catetory?.toLowerCase() ?? "all",
      });
      ApiResponse.getResponse(response);
      proSpotLightModel = ProSpotLightModel.fromJson(response.body);
      isLoadSpotLight = false;
      update();
    } on ApiError catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadSpotLight = false;
      update();
    }
  }

  void clearPostData() {
    uploadImag = null;
    title.clear();
    categorys.clear();
    amount.clear();
    completedAt.clear();
    location.clear();
  }
}
