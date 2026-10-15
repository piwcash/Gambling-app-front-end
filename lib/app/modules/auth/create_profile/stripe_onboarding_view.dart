import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/modules/select_interface/select_interface_controller.dart';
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
  bool _isLoading = true;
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
          onPageStarted: (url) {
            _handleUrlChange(url);
            _setLoading(true);
          },
          onPageFinished: (url) {
            _setLoading(false);
            _handleUrlChange(url);
          },
          onWebResourceError: (_) => _setLoading(false),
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

  void _setLoading(bool value) {
    if (!mounted) return;
    setState(() => _isLoading = value);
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
    final isAgent =
        Get.isRegistered<SelectInterfaceController>() &&
        Get.find<SelectInterfaceController>().selectedInterface.value ==
            'Agent';
    Get.offNamed(isAgent ? Routes.AGENT_ADDRESS : Routes.YOUR_FAVOURITES_LIST);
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
                    '',
                    style: TextStyle(
                      color: AppColors.kPrimaryColor,
                      fontSize: 14.spMin,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              yHeight(18.h),
              Expanded(
                child: Stack(
                  children: [
                    WebViewWidget(controller: _webViewController),
                    if (_isLoading)
                      Center(
                        child: CircularProgressIndicator(
                          color: AppColors.kPrimaryColor,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
