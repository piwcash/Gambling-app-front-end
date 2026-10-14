import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

class NoteView extends StatelessWidget {
  const NoteView({super.key, this.onAddNote, this.onDeleteNote});

  final VoidCallback? onAddNote;
  final ValueChanged<int>? onDeleteNote;

  static const _notes = [
    (
      title: 'Check next match odds',
      date: 'May 8, 2026',
      time: '10:30 AM',
      description:
          'Review odds for tomorrow’s matches and compare with market trends. Focus on premier League and La Liga game.',
    ),
    (
      title: 'Review yesterday results',
      date: 'May 7, 2026',
      time: '06:15 PM',
      description:
          'Analyze yesterday’s voting results and check accuracy. Update my strategy based on performance.',
    ),
    (
      title: 'Update voting strategy',
      date: 'May 6, 2026',
      time: '02:40 PM',
      description:
          'Adjust strategy for upcoming weekend matches. Focus on top teams and recent form.',
    ),
    (
      title: 'Player performance notes',
      date: 'May 5, 2026',
      time: '11:20 AM',
      description:
          'Track Key player stats, injuries and team form. check recent head-to-head records.',
    ),
    (
      title: 'Upcoming fixtures to watch',
      date: 'May 3, 2026',
      time: '9:45 AM',
      description:
          'List of important matches this week. Focus on high-value games for voting.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 18.h, 16.w, 0.h),
          child: Column(
            children: [
              CommonHeader(
                title: 'Notes',
                actionWidget: CommonButton(
                  title: '+ Add Note',
                  width: 96.w,
                  height: 32.h,
                  borderRadius: 5,
                  textSize: 14.spMin,
                  onPressed: onAddNote,
                ),
              ),
              yHeight(24.h),
              Expanded(
                child: ListView.separated(
                  itemCount: _notes.length,
                  separatorBuilder: (context, index) => yHeight(14.h),
                  itemBuilder: (context, index) => _noteCard(index),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _noteCard(int index) {
    final note = _notes[index];
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: const Color(0xFF080E0D),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38.w,
                height: 38.w,
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF2C0B0D),
                  border: Border.all(
                    color: AppColors.amaranth.withValues(alpha: 0.45),
                  ),
                ),
                child: AppAssets.iconsFileText.svg(color: AppColors.white),
              ),
              xWidth(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: note.title,
                      textSize: 16.spMin,
                      fontWeight: FontWeight.w500,
                      lineHeight: 1.3,
                    ),
                    yHeight(3.h),
                    AppText(
                      text: '${note.date}   •   ${note.time}',
                      textSize: 14.spMin,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey929292,
                      lineHeight: 1.3,
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Delete note',
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(minWidth: 32.w, minHeight: 38.w),
                onPressed: onDeleteNote == null
                    ? null
                    : () => onDeleteNote!(index),
                icon: AppAssets.iconsTrash.svg(
                  width: 20.w,
                  height: 20.w,
                  color: AppColors.amaranth,
                ),
              ),
            ],
          ),
          yHeight(14.h),
          AppText(
            text: note.description,
            textSize: 14.spMin,
            fontWeight: FontWeight.w400,
            color: AppColors.greC9C9C9,
            lineHeight: 1.6,
          ),
        ],
      ),
    );
  }
}
