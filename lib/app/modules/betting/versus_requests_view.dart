import 'package:flutter/material.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

/// Sample requests until the versus API is connected.
class VersusRequestsView extends StatefulWidget {
  const VersusRequestsView({super.key});

  @override
  State<VersusRequestsView> createState() => _VersusRequestsViewState();
}

class _VersusRequestsViewState extends State<VersusRequestsView> {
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

  Widget _versusRequestList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppText(
          text:
              'Manage your incoming challenges. Accept or decline a request below.',
          textSize: 14,
          lineHeight: 1.4,
          color: AppColors.grey676D73,
        ),
        yHeight(12),
        for (var i = 0; i < _versusRequests.length; i++)
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppText(
                          text: _versusRequests[i].name,
                          fontWeight: FontWeight.w600,
                          maxlines: 1,
                        ),
                      ),
                      const SizedBox(width: 8),
                      AppText(
                        text: _versusRequests[i].status,
                        textSize: 13,
                        color: _versusRequests[i].status == 'Accepted'
                            ? Colors.greenAccent
                            : _versusRequests[i].status == 'Declined'
                            ? Colors.redAccent
                            : Colors.amber,
                      ),
                    ],
                  ),
                  yHeight(12),
                  AppText(
                    text:
                        'Stake per player: ${_versusRequests[i].stake}\nTotal pot: ${_versusRequests[i].stake * 2}',
                    textSize: 14,
                    lineHeight: 1.5,
                    fontFamily: AppStrings.fontFamilyManrope,
                  ),
                  if (_versusRequests[i].status == 'Pending') ...[
                    yHeight(16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => _respondToRequest(i, 'Declined'),
                            child: const AppText(text: 'Decline', textSize: 14),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: CommonButton(
                            title: 'Accept',
                            height: 40,
                            textSize: 14,
                            onPressed: () => _respondToRequest(i, 'Accepted'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.backgroundColor,
        colorScheme: const ColorScheme.dark(primary: AppColors.amaranth),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const AppText(
            text: 'Versus requests',
            textSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(15),
          child: _versusRequestList(),
        ),
      ),
    );
  }
}
