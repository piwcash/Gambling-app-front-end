import 'package:capturepro/app/common/constants.dart';
import 'package:capturepro/app/common/util/camera_helper.dart';
import 'package:capturepro/app/data/api_helper.dart';
import 'package:capturepro/app/data/api_response.dart';
import 'package:capturepro/app/data/errors/api_error.dart';
import 'package:capturepro/app/models/community_post_detail_model.dart';
import 'package:capturepro/app/models/pro_post_list_model.dart';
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

  late CameraHelper cameraHelper;
  final formKey = GlobalKey<FormState>();
  String? uploadImag;
  String? updateImages;

  ProPostListingModel? proPostListingModel;
  bool isLoadPost = false;
  bool isLoadQuestion = false;
  QuestiongListingModel? questiongListingModel;
  CommunityPostDetailModel? communityPostDetailModel;
  String? questionCategory;

  // Sub tabs for Projects
  final List<String> projectSubTabs = [
    'near you',
    'Kitchen',
    'Roofing',
    'Pavers',
    'Solar',
  ];
  final selectedProjectTabIndex = 0.obs;

  // Sub tabs for Q&A
  final List<String> qnaSubTabs = [
    'All',
    'Kitchen',
    'Roofing',
    'Pavers',
    'Solar',
    'General',
  ];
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

  // Sample projects data
  final List<Map<String, dynamic>> _allProjects = [
    {
      'id': 1,
      'title': 'Modern Kitchen Renovation',
      'imageAsset': 'assets/images/sample.png',
      'price': '\$45,000',
      'completionTime': '3 months',
      'location': 'San Francisco, CA',
      'likes': 124,
      'category': 'Kitchen',
      'isLiked': false,
    },
    {
      'id': 2,
      'title': 'Contemporary Kitchen Remodel',
      'imageAsset': 'assets/images/sample.png',
      'price': '\$38,000',
      'completionTime': '2.5 months',
      'location': 'Los Angeles, CA',
      'likes': 156,
      'category': 'Kitchen',
      'isLiked': false,
    },
    {
      'id': 3,
      'title': 'Residential Roof Replacement',
      'imageAsset': 'assets/images/sample.png',
      'price': '\$25,000',
      'completionTime': '2 weeks',
      'location': 'New York, NY',
      'likes': 89,
      'category': 'Roofing',
      'isLiked': false,
    },
    {
      'id': 4,
      'title': 'Commercial Roof Repair',
      'imageAsset': 'assets/images/sample.png',
      'price': '\$75,000',
      'completionTime': '1 month',
      'location': 'Chicago, IL',
      'likes': 67,
      'category': 'Roofing',
      'isLiked': false,
    },
    {
      'id': 5,
      'title': 'Backyard Paver Patio',
      'imageAsset': 'assets/images/sample.png',
      'price': '\$18K',
      'completionTime': '3 weeks',
      'location': 'Miami, FL',
      'likes': 201,
      'category': 'Pavers',
      'isLiked': false,
    },
    {
      'id': 6,
      'title': 'Driveway Paver Installation',
      'imageAsset': 'assets/images/sample.png',
      'price': '\$32,000',
      'completionTime': '1 month',
      'location': 'Austin, TX',
      'likes': 143,
      'category': 'Pavers',
      'isLiked': false,
    },
    {
      'id': 7,
      'title': 'Residential Solar Panel Installation',
      'imageAsset': 'assets/images/sample.png',
      'price': '\$65,000',
      'completionTime': '1.5 months',
      'location': 'Phoenix, AZ',
      'likes': 298,
      'category': 'Solar',
      'isLiked': false,
    },
    {
      'id': 8,
      'title': 'Commercial Solar Array Setup',
      'imageAsset': 'assets/images/sample.png',
      'price': '\$450,000',
      'completionTime': '4 months',
      'location': 'San Diego, CA',
      'likes': 178,
      'category': 'Solar',
      'isLiked': false,
    },
    {
      'id': 9,
      'title': 'Luxury Home Kitchen Upgrade',
      'imageAsset': 'assets/images/sample.png',
      'price': '\$92,000',
      'completionTime': '4 months',
      'location': 'Seattle, WA',
      'likes': 334,
      'category': 'Kitchen',
      'isLiked': false,
    },
    {
      'id': 10,
      'title': 'Historic Home Roof Restoration',
      'imageAsset': 'assets/images/sample.png',
      'price': '\$55,000',
      'completionTime': '2 months',
      'location': 'Boston, MA',
      'likes': 112,
      'category': 'Roofing',
      'isLiked': false,
    },
  ];

  // Q&A data with categories
  final List<Map<String, dynamic>> _allQuestions = [
    {
      'id': 1,
      'userName': 'Sarah Mitchell',
      'userImage': 'assets/images/sample.png',
      'timeAgo': '2 hours ago',
      'question':
          'Is \$28,000 a fair price for a complete roof replacement on a 2,500 sq ft home?',
      'category': 'Kitchen',
      'isFastResponse': true,
      'isTrending': true,
      'answerAuthor': 'Mike Johnson',
      'isPro': true,
      'answerText':
          'Quartz is the best option for durability and low maintenance. It\'s non-porous, resists stains, and doesn\'t require sealing.',
      'upvotes': 24,
      'likes': 45,
      'answersCount': 12,
      'isLiked': false,
    },
    {
      'id': 2,
      'userName': 'John Davis',
      'userImage': 'assets/images/sample.png',
      'timeAgo': '5 hours ago',
      'question': 'How long does a typical roof replacement take?',
      'category': 'Roofing',
      'isFastResponse': false,
      'isTrending': true,
      'answerAuthor': 'Roofing Pro Inc.',
      'isPro': true,
      'answerText':
          'Most residential roof replacements take 1-3 days depending on size and weather. Larger homes may take up to a week.',
      'upvotes': 18,
      'likes': 32,
      'answersCount': 8,
      'isLiked': false,
    },
    {
      'id': 3,
      'userName': 'Emily Rodriguez',
      'userImage': 'assets/images/sample.png',
      'timeAgo': '1 day ago',
      'question': 'Are pavers or concrete better for driveways?',
      'category': 'Pavers',
      'isFastResponse': true,
      'isTrending': true,
      'answerAuthor': 'David Stone',
      'isPro': true,
      'answerText':
          'Pavers offer better flexibility and easier repairs. They can handle freeze-thaw cycles better and individual pavers can be replaced if damaged.',
      'upvotes': 31,
      'likes': 67,
      'answersCount': 15,
      'isLiked': false,
    },
    {
      'id': 4,
      'userName': 'Robert Chen',
      'userImage': 'assets/images/sample.png',
      'timeAgo': '1 day ago',
      'question': 'Do solar panels work in cloudy weather?',
      'category': 'Solar',
      'isFastResponse': false,
      'isTrending': false,
      'answerAuthor': 'Solar Expert Team',
      'isPro': true,
      'answerText':
          'Yes! Solar panels still work on cloudy days, producing 10-25% of their normal output. Modern panels are quite efficient even in diffused light.',
      'upvotes': 42,
      'likes': 89,
      'answersCount': 20,
      'isLiked': false,
    },
    {
      'id': 5,
      'userName': 'Lisa Thompson',
      'userImage': 'assets/images/sample.png',
      'timeAgo': '2 days ago',
      'question': 'What permits do I need for a kitchen remodel?',
      'category': 'Kitchen',
      'isFastResponse': true,
      'isTrending': false,
      'answerAuthor': 'Construction Advisor',
      'isPro': false,
      'answerText':
          'Typically you\'ll need permits for electrical, plumbing, and structural changes. Minor cosmetic updates usually don\'t require permits. Check with your local building department.',
      'upvotes': 15,
      'likes': 28,
      'answersCount': 6,
      'isLiked': false,
    },
    {
      'id': 6,
      'userName': 'Michael Brown',
      'userImage': 'assets/images/sample.png',
      'timeAgo': '3 days ago',
      'question': 'How much does asphalt shingle roof last?',
      'category': 'Roofing',
      'isFastResponse': false,
      'isTrending': false,
      'answerAuthor': 'Roof Masters',
      'isPro': true,
      'answerText':
          'Quality asphalt shingles typically last 20-30 years with proper maintenance. Premium architectural shingles can last even longer, up to 50 years.',
      'upvotes': 27,
      'likes': 51,
      'answersCount': 11,
      'isLiked': false,
    },
    {
      'id': 7,
      'userName': 'Amanda Wilson',
      'userImage': 'assets/images/sample.png',
      'timeAgo': '4 days ago',
      'question': 'How do I choose a reliable contractor?',
      'category': 'General',
      'isFastResponse': true,
      'isTrending': true,
      'answerAuthor': 'Expert Advisor',
      'isPro': true,
      'answerText':
          'Check licenses, insurance, references, and online reviews. Get multiple quotes and ensure everything is in writing before starting work.',
      'upvotes': 38,
      'likes': 72,
      'answersCount': 18,
      'isLiked': false,
    },
    {
      'id': 8,
      'userName': 'David Park',
      'userImage': 'assets/images/sample.png',
      'timeAgo': '5 days ago',
      'question': 'What is the ROI on solar panels?',
      'category': 'Solar',
      'isFastResponse': false,
      'isTrending': false,
      'answerAuthor': 'Solar Finance Expert',
      'isPro': true,
      'answerText':
          'Most homeowners see ROI within 6-10 years. With federal tax credits and local incentives, payback can be even faster. Panels typically last 25-30 years.',
      'upvotes': 33,
      'likes': 58,
      'answersCount': 14,
      'isLiked': false,
    },
  ];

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
    postListingCall();
    questionListing();
    cameraHelper = CameraHelper(this);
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
    update(['projectSubTabs', 'projectsList']);
    postListingCall(catetory: category);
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

  List<Map<String, dynamic>> getFilteredProjects() {
    final selectedCategory = projectSubTabs[selectedProjectTabIndex.value];

    // Show all projects for "near you" tab
    if (selectedCategory == 'near you') {
      return _allProjects;
    }

    // Filter by category for other tabs
    return _allProjects
        .where((project) => project['category'] == selectedCategory)
        .toList();
  }

  List<Map<String, dynamic>> getFilteredQuestions() {
    final selectedCategory = qnaSubTabs[selectedQnaTabIndex.value];

    // Show all questions for "All" tab
    if (selectedCategory == 'All') {
      return _allQuestions;
    }

    // Filter by category for other tabs
    return _allQuestions
        .where((question) => question['category'] == selectedCategory)
        .toList();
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

  void toggleQuestionLike(dynamic questionId) {
    final questionIndex = _allQuestions.indexWhere(
      (q) => q['id'] == questionId,
    );

    if (questionIndex != -1) {
      final question = _allQuestions[questionIndex];
      final isCurrentlyLiked = question['isLiked'] ?? false;

      _allQuestions[questionIndex]['isLiked'] = !isCurrentlyLiked;

      if (isCurrentlyLiked) {
        _allQuestions[questionIndex]['likes'] = (question['likes'] ?? 0) - 1;
      } else {
        _allQuestions[questionIndex]['likes'] = (question['likes'] ?? 0) + 1;
      }

      update(['questionsList']);
    }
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
        "category": catetory ?? "Home",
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
  Future<void> communityPostLike({String? communityID}) async {
    try {
      CustomLoaders.showLoading();
      update();
      final response = await _apiHelper.postApi(Constants.postLikeUrl, {
        "community_post_id": communityID,
      });
      ApiResponse.getResponse(response);
      CustomLoaders.closeDialog();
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

  void clearPostData() {
    uploadImag = null;
    title.clear();
    categorys.clear();
    amount.clear();
    completedAt.clear();
    location.clear();
  }
}
