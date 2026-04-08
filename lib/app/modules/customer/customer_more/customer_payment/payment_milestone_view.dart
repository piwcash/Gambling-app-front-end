import 'package:capturepro/app/modules/customer/customer_more/customer_payment/payment_milstone_widget.dart';
import 'package:capturepro/app/modules/widgets/release_payment_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../../common/util/exports.dart';
import '../../../../constants/app_assets.dart';
import '../../../widgets/app_text.dart';

class PaymentMilestonesPage extends StatefulWidget {
  const PaymentMilestonesPage({super.key});

  @override
  State<PaymentMilestonesPage> createState() => _PaymentMilestonesPageState();
}

class _PaymentMilestonesPageState extends State<PaymentMilestonesPage> {
  List<MilestoneApiData> milestones = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchMilestones();
  }

  Future<void> _fetchMilestones() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    try {
      // Mock data - Replace this with actual API call later
      setState(() {
        milestones = _getMockMilestones();
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  /// Mock data - Replace with actual API call
  List<MilestoneApiData> _getMockMilestones() {
    return [
      MilestoneApiData(
        id: 1,
        number: 1,
        status: 3, // Released
        amount: '\$2,000',
        description: 'Buying materials',
        releasedDate: DateTime(2024, 11, 20),
      ),
      MilestoneApiData(
        id: 2,
        number: 2,
        status: 2, // In Escrow
        amount: '\$1,500',
        description: 'Demolition and preparation',
      ),
      MilestoneApiData(
        id: 3,
        number: 3,
        status: 1, // Release Requested
        amount: '\$2,500',
        description: 'Installing cabinets and countertops',
        requesterName: 'John Smith',
        requestDate: DateTime(2024, 11, 23),
      ),
      MilestoneApiData(
        id: 4,
        number: 4,
        status: 0, // Pending
        amount: '\$1,500',
        description: 'Final inspection and cleanup',
      ),
      MilestoneApiData(
        id: 5,
        number: 5,
        status: 3, // Released
        amount: '\$2,000',
        description: 'Buying ',
        releasedDate: DateTime(2024, 11, 20),
      ),
    ];
  }

  void _handlePrimaryAction(MilestoneApiData milestone) {
    if (milestone.status == 1 || milestone.status == 2) {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (_) => const ReleasePaymentSheet(),
      );
    }
  }

  void _handleSecondaryAction(MilestoneApiData milestone) {
    // Handle decline logic
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Declined milestone ${milestone.number}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Expanded(
                          child: AppText(
                            text: 'Payment Milestones',
                            textSize: 20.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w700,
                            color: AppColors.black,
                          ),
                        ),
                        InkWell(
                          onTap: () => Get.back(),
                          borderRadius: BorderRadius.circular(999.r),
                          child: Padding(
                            padding: EdgeInsets.all(8.w),
                            child: Icon(
                              Icons.close,
                              size: 20.spMin,
                              color: AppColors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    AppText(
                      text:
                          'Adjust dates, payment milestones, and add\nspecific terms for this project',
                      textSize: 13.spMin,
                      height: 1.35,
                      fontFamily: AppStrings.fontFamilyChivo,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey6A7282,
                    ),
                    SizedBox(height: 10.h),
                    Divider(
                      height: 1,
                      color: AppColors.grey6A7282.withValues(alpha: 0.25),
                    ),
                    SizedBox(height: 12.h),

                    // Section header with total
                    Row(
                      children: [
                        Expanded(
                          child: AppText(
                            text: 'Payment Milestones',
                            textSize: 15.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                        ),
                        AppText(
                          text: _calculateTotal(),
                          textSize: 15.spMin,
                          fontFamily: AppStrings.fontFamilyRocGrotesk,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black,
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    AppText(
                      text:
                          'Define payment stages with "due upon completion\nof..." for each milestone',
                      textSize: 13.spMin,
                      height: 1.35,
                      fontFamily: AppStrings.fontFamilyChivo,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey6A7282,
                    ),
                    SizedBox(height: 12.h),

                    // Payment Stages container
                    Container(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: 'Payment Stages',
                            textSize: 18.spMin,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                          SizedBox(height: 10.h),
                          ...milestones.map(
                            (milestone) => Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: DynamicMilestoneCard(
                                data: milestone,
                                onPrimaryAction: _handlePrimaryAction,
                                onSecondaryAction: _handleSecondaryAction,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 14.h),

                    // Info panel at bottom
                    _InfoPanel(
                      title: 'How milestone payments work:',
                      bullets: const [
                        'Payments are held in escrow until you approve each milestone',
                        'The professional can request payment release when work is completed',
                        'Review completed work before releasing each milestone',
                      ],
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  String _calculateTotal() {
    double total = 0;
    for (var milestone in milestones) {
      final amount =
          double.tryParse(milestone.amount.replaceAll(RegExp(r'[^\d.]'), '')) ??
          0;
      total += amount;
    }
    return '\$${total.toStringAsFixed(0)}';
  }
}

class _InfoPanel extends StatelessWidget {
  final String title;
  final List<String> bullets;

  const _InfoPanel({required this.title, required this.bullets});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFBFDBFE)),
      ),
      padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppAssets.iconsInfo.svg(color: const Color(0xFF1C398E)),
              SizedBox(width: 10.w),
              AppText(
                text: title,
                textSize: 16.spMin,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF1C398E),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          ...bullets.map(
            (b) => Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 3.h, left: 30),
                    child: Container(
                      width: 4.w,
                      height: 4.w,
                      decoration: const BoxDecoration(
                        color: Color(0xFF1C398E),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: AppText(
                        text: b,
                        textSize: 12.5.spMin,
                        height: 1.35,
                        fontFamily: AppStrings.fontFamilyChivo,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF1C398E),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
