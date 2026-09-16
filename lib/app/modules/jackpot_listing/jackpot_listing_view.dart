import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/player_back_icon.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'jackpot_list_detail_view.dart';
import 'jackpot_listing_controller.dart';

class JackpotListingView extends GetView<JackpotListingController> {
  const JackpotListingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        leading: const BackIconButton().paddingOnly(left: 20),
        title: const AppText(
          text: 'Jackpots',
          color: Colors.white,
          textSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: GetBuilder<JackpotListingController>(
          builder: (controller) => ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
            itemCount: controller.jackpotListModel?.data?.length ?? 0,
            separatorBuilder: (context, index) => yHeight(14),
            itemBuilder: (context, index) {
              final jackpot = controller.jackpotListModel!.data![index];
              return Material(
                color: const Color(0xFF0D1217),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(color: Color(0xFF1C242C)),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => controller.jackpotDetailCall(jackpot.fixtureId),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: AppText(
                                text: jackpot.title ?? '',
                                color: Colors.white,
                                textSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            AppText(
                              text: intFormat(jackpot.prizePool ?? 0),
                              color: Colors.red,
                              textSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ],
                        ),
                        yHeight(10),
                        AppText(
                          text:
                              '${intFormat(jackpot.entryFee ?? 0)} entry • Shared jackpot',
                          color: Color(0xFFB8BCC2),
                          textSize: 13,
                        ),
                        yHeight(10),
                        AppText(
                          text: jackpot.description ?? '',
                          color: Color(0xFF9EA3AA),
                          textSize: 13,
                          lineHeight: 1.45,
                          fontWeight: FontWeight.w400,
                        ),
                        if (jackpot.hasEntered == true) ...[
                          yHeight(18),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF021C10),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: const Color(0xFF075C2E),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.emoji_events,
                                  color: Color(0xFF24D46B),
                                  size: 22,
                                ),
                                xWidth(10),
                                Expanded(
                                  child: AppText(
                                    text: jackpot.submissionStatus ?? '',
                                    color: Color(0xFF24D46B),
                                    textSize: 13,
                                    lineHeight: 1.3,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        yHeight(18),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppText(
                              text: 'View details',
                              color: Colors.white,
                              textSize: 14,
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: Colors.white,
                              size: 20,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
