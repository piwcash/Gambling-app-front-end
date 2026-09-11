import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/routes/app_pages.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

/// Sample requests until the versus API is connected.
class VersusRequestsView extends StatefulWidget {
  const VersusRequestsView({super.key});

  @override
  State<VersusRequestsView> createState() => _VersusRequestsViewState();
}

class _VersusRequestsViewState extends State<VersusRequestsView> {
  bool _showSent = true;
  static const _red = Color(0xFFE50914);
  final _sentRequests = [
    (name: 'Alex', stake: 25, status: 'Pending'),
    (name: 'John', stake: 50, status: 'Pending'),
  ];
  final _versusRequests = [
    (name: 'Alex', stake: 25, status: 'Pending'),
    (name: 'John', stake: 50, status: 'Pending'),
    (name: 'David', stake: 100, status: 'Pending'),
  ];

  void _respondToRequest(int index, String status) {
    setState(() {
      final request = _versusRequests[index];
      _versusRequests[index] = (
        name: request.name,
        stake: request.stake,
        status: status,
      );
    });
  }

  Widget _tab(String title, bool sent) {
    final selected = _showSent == sent;
    return Expanded(
      child: SizedBox(
        height: 42,
        child: OutlinedButton(
          onPressed: () => setState(() => _showSent = sent),
          style: OutlinedButton.styleFrom(
            backgroundColor: selected ? _red : Colors.transparent,
            foregroundColor: selected ? Colors.white : AppColors.grey929292,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            side: BorderSide(
              color: selected ? _red : Colors.white.withValues(alpha: .10),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }

  Widget _requestCard(int index) {
    final request = (_showSent ? _sentRequests : _versusRequests)[index];
    final pending = request.status == 'Pending';
    final accepted = request.status == 'Accepted';
    return GestureDetector(
      onTap: _showSent ? null : () => Get.toNamed(Routes.VERSUS_DETAIL),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: AppColors.black0D1114,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: .06)),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundImage: AssetImage(AppAssets.imagesUserPhoto),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: request.name,
                        textSize: 20,
                        fontWeight: FontWeight.w600,
                        maxlines: 1,
                      ),
                      const SizedBox(height: 2),
                      AppText(
                        text: 'Phone number unavailable',
                        textSize: 14,
                        color: AppColors.grey929292,
                      ),
                      const SizedBox(height: 2),
                      AppText(
                        text:
                            'Stake per player: ${request.stake}\nTotal pot: ${request.stake * 2}',
                        textSize: 14,
                        lineHeight: 1.5,
                        color: AppColors.grey929292,
                        fontFamily: AppStrings.fontFamilyManrope,
                      ),
                    ],
                  ),
                ),
                if (_showSent)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD326),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Text(
                      'Pending',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                if (!_showSent)
                  const Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: AppColors.grey929292,
                  ),
              ],
            ),
            if (!_showSent) ...[
              const SizedBox(height: 13),
              if (pending)
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.grey929292,
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: .08),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () => _respondToRequest(index, 'Declined'),
                        child: const Text(
                          'Decline',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: _red,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () => _respondToRequest(index, 'Accepted'),
                        child: const Text(
                          'Accept',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              else
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: (accepted ? Colors.green : _red).withValues(
                      alpha: .12,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    request.status,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: accepted
                          ? const Color(0xFF32D74B)
                          : Colors.redAccent,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.backgroundColor,
        colorScheme: const ColorScheme.dark(primary: _red),
      ),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.backgroundColor,
          surfaceTintColor: Colors.transparent,
          centerTitle: true,
          leading: IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: () => Navigator.of(context).maybePop(),
            icon: AppAssets.iconsBackIcon.svg(width: 20, height: 15),
          ),
          title: const AppText(
            text: 'My Requests',
            textSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        body: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              children: [
                yHeight(10.h),
                Row(
                  children: [
                    _tab('Sent Requests', true),
                    const SizedBox(width: 12),
                    _tab('Received Requests', false),
                  ],
                ),
                const SizedBox(height: 22),
                Expanded(
                  child: ListView.builder(
                    itemCount:
                        (_showSent ? _sentRequests : _versusRequests).length,
                    itemBuilder: (_, index) => _requestCard(index),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
