import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/routes/app_pages.dart';
import 'package:webview_flutter/webview_flutter.dart';

class StripeOnboardingView extends StatefulWidget {
  const StripeOnboardingView({super.key});

  @override
  State<StripeOnboardingView> createState() => _StripeOnboardingViewState();
}

class _StripeOnboardingViewState extends State<StripeOnboardingView> {
  late final WebViewController _webViewController;
  late final Uri _onboardingUri;
  int _loadingProgress = 0;
  bool _hasNavigatedToFavourites = false;

  @override
  void initState() {
    super.initState();

    final arguments = Get.arguments;
    final url = arguments is Map ? arguments['url']?.toString() ?? '' : '';
    _onboardingUri = Uri.parse(url);

    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(AppColors.backgroundColor)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (!mounted) return;
            setState(() => _loadingProgress = progress);
          },
          onPageStarted: _handleUrlChange,
          onUrlChange: (change) {
            final url = change.url;
            if (url == null) return;
            _handleUrlChange(url);
          },
          onPageFinished: (_) {
            if (!mounted) return;
            setState(() => _loadingProgress = 100);
          },
        ),
      );

    if (url.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.snackbar('Error', 'Stripe onboarding URL not found.');
        Get.back();
      });
      return;
    }

    _webViewController.loadRequest(_onboardingUri);
  }

  void _handleUrlChange(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null || !_isStripeOnboardingCompleted(uri)) return;
    _goToFavourites();
  }

  bool _isStripeOnboardingCompleted(Uri uri) {
    final lowerPath = uri.path.toLowerCase();
    final lowerUrl = uri.toString().toLowerCase();
    final isStripePage = uri.host.toLowerCase().contains('stripe.com');
    final isInitialUrl = uri.toString() == _onboardingUri.toString();

    if (!isStripePage && !isInitialUrl) {
      return true;
    }

    return lowerPath.contains('return') ||
        lowerPath.contains('success') ||
        lowerPath.contains('complete') ||
        lowerUrl.contains('status=success') ||
        lowerUrl.contains('success=true') ||
        lowerUrl.contains('onboarding=complete');
  }

  void _goToFavourites() {
    if (_hasNavigatedToFavourites) return;
    _hasNavigatedToFavourites = true;
    Get.offNamed(Routes.YOUR_FAVOURITES_LIST);
  }

  Future<void> _handleBack() async {
    if (await _webViewController.canGoBack()) {
      await _webViewController.goBack();
      return;
    }
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(15.w, 10.h, 15.w, 0),
          child: Column(
            children: [
              CommonHeader(
                title: 'Stripe Setup',
                onBackTap: _handleBack,
                actionWidget: TextButton(
                  onPressed: _goToFavourites,
                  child: Text(
                    'Done',
                    style: TextStyle(
                      color: AppColors.kPrimaryColor,
                      fontSize: 14.spMin,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              yHeight(18.h),
              if (_loadingProgress < 100)
                LinearProgressIndicator(
                  value: _loadingProgress / 100,
                  color: AppColors.kPrimaryColor,
                  backgroundColor: AppColors.black0D1114,
                ),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: WebViewWidget(controller: _webViewController),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
