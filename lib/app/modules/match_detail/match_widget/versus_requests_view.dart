import 'package:sportbetting/app/modules/match_detail/match_screen/match_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:sportbetting/app/common/constants.dart';
import 'package:get/get.dart';
import 'package:sportbetting/app/routes/app_pages.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/constants/app_strings.dart';

typedef _Request = ({
  int? id,
  String name,
  String phone,
  String? photo,
  int? stake,
  String status,
});

/// Sent and received versus requests.
class VersusRequestsView extends StatefulWidget {
  const VersusRequestsView({super.key});

  @override
  State<VersusRequestsView> createState() => _VersusRequestsViewState();
}

class _VersusRequestsViewState extends State<VersusRequestsView> {
  bool _showSent = true;
  static const _red = Color(0xFFE50914);
  final _controller = Get.find<MatchDetailController>();
  List<_Request> _sentRequests = [];
  List<_Request> _versusRequests = [];
  bool _loading = false;
  bool _responding = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _loadRequests(true);
    });
  }

  String _status(String? value) {
    final status = value?.trim() ?? '';
    if (status.isEmpty) return 'Unknown';
    return status[0].toUpperCase() + status.substring(1).toLowerCase();
  }

  Future<void> _loadRequests(bool sent) async {
    if (_loading) return;
    setState(() {
      _showSent = sent;
      _loading = true;
    });
    try {
      if (sent) {
        await _controller.mineVersusCall();
        if (!mounted) return;
        setState(() {
          _sentRequests = (_controller.versusMineModel?.data ?? [])
              .map(
                (request) => (
                  id: request.id,
                  name: request.opponent?.fullName ?? 'Unknown player',
                  phone:
                      request.opponent?.phoneNumber ??
                      'Phone number unavailable',
                  photo: request.opponent?.profilePhoto,
                  stake: request.betAmount,
                  status: _status(request.status),
                ),
              )
              .toList();
        });
      } else {
        await _controller.incomingVerseCall();
        if (!mounted) return;
        setState(() {
          _versusRequests = (_controller.versusIncomingModel?.data ?? [])
              .map(
                (request) => (
                  id: request.id,
                  name: request.challenger?.fullName ?? 'Unknown player',
                  phone:
                      request.challenger?.phoneNumber ??
                      'Phone number unavailable',
                  photo: request.challenger?.profilePhoto,
                  stake: request.betAmount,
                  status: _status(request.status),
                ),
              )
              .toList();
        });
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _respondToRequest(int index, String action) async {
    if (_responding || _loading) return;
    final request = _versusRequests[index];
    final id = request.id;
    if (id == null) {
      Get.snackbar(
        'Error',
        'Request ID is unavailable.',
        colorText: AppColors.white,
      );
      return;
    }
    int? teamId;
    if (action == 'accept') {
      for (final incoming in _controller.versusIncomingModel?.data ?? []) {
        if (incoming.id == id) {
          // final homeTeamId = incoming.fixture?.homeTeam?.id;
          final awayTeamId = incoming.fixture?.awayTeam?.id;
          teamId = awayTeamId;
          break;
        }
      }
      if (teamId == null || teamId <= 0) {
        Get.snackbar(
          'Error',
          'Home and away team IDs are unavailable for this request.',
          colorText: AppColors.white,
        );
        return;
      }
    }
    setState(() => _responding = true);
    try {
      final success = await _controller.accepOrDeclineCall(
        id: id,
        action: action,
        teamId: teamId,
      );
      if (!mounted || !success) return;
      if (action == 'accept') {
        await _controller.versusMatchDeatilCall(id: id);
        if (!mounted) return;
        await Get.toNamed(
          Routes.VERSUS_DETAIL,
          arguments: {
            ..._detailArguments(request),
            'requestId': _controller.acceptedVersusData?['id'],
            'teamId': _controller.acceptedVersusData?['fixture_id'],
          },
        );
        if (!mounted) return;
      }
      await _loadRequests(false);
    } finally {
      if (mounted) setState(() => _responding = false);
    }
  }

  Widget _tab(String title, bool sent) {
    final selected = _showSent == sent;
    return Expanded(
      child: SizedBox(
        height: 42,
        child: OutlinedButton(
          onPressed: _loading || _responding ? null : () => _loadRequests(sent),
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

  Map<String, dynamic> _detailArguments(_Request request) {
    final photo = request.photo?.trim() ?? '';
    final photoUrl = photo.startsWith('https://') || photo.startsWith('http://')
        ? photo
        : '${Constants.profilePhotoPathUrl}$photo';
    return {
      'requestId': request.id,
      'opponentName': request.name,
      'opponentPhone': request.phone,
      'profilePhoto': photo.isEmpty ? null : photoUrl,
      'betAmount': request.stake,
      'status': request.status,
    };
  }

  Widget _requestCard(int index) {
    final request = (_showSent ? _sentRequests : _versusRequests)[index];
    final photo = request.photo?.trim() ?? '';
    final photoUrl = photo.startsWith('https://') || photo.startsWith('http://')
        ? photo
        : '${Constants.profilePhotoPathUrl}$photo';
    final pending = request.status == 'Pending';
    final accepted = request.status == 'Accepted';
    return GestureDetector(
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
                CircleAvatar(
                  radius: 24,
                  backgroundImage: const AssetImage(AppAssets.imagesUserPhoto),
                  foregroundImage: photo.isNotEmpty
                      ? NetworkImage(photoUrl)
                      : null,
                  onForegroundImageError:
                      request.photo?.trim().isNotEmpty == true
                      ? (_, _) {}
                      : null,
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
                        text: request.phone,
                        textSize: 14,
                        color: AppColors.grey929292,
                      ),
                      const SizedBox(height: 2),
                      AppText(
                        text: 'Stake per player: ${request.stake ?? '—'}',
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
                    child: Text(
                      request.status,
                      style: const TextStyle(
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
                        onPressed: _loading || _responding
                            ? null
                            : () => _respondToRequest(index, 'decline'),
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
                        onPressed: _loading || _responding
                            ? null
                            : () => _respondToRequest(index, 'accept'),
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
                  child: (_showSent ? _sentRequests : _versusRequests).isEmpty
                      ? Center(
                          child: AppText(
                            text: _loading
                                ? 'Loading requests...'
                                : 'No requests found',
                            color: AppColors.grey929292,
                          ),
                        )
                      : ListView.builder(
                          itemCount:
                              (_showSent ? _sentRequests : _versusRequests)
                                  .length,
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
