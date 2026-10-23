import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sportbetting/app/common/util/extensions.dart';
import 'package:sportbetting/app/common/util/helper.dart';
import 'package:sportbetting/app/common_widget/app_text.dart';
import 'package:sportbetting/app/common_widget/common_button.dart';
import 'package:sportbetting/app/common_widget/common_header.dart';
import 'package:sportbetting/app/common_widget/custom_text_field.dart';
import 'package:sportbetting/app/constants/app_strings.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';
import 'package:sportbetting/app/models/notes_model.dart';
import 'home_controller.dart';

class NoteView extends StatefulWidget {
  const NoteView({super.key, this.onAddNote, this.onDeleteNote});

  final VoidCallback? onAddNote;
  final ValueChanged<int>? onDeleteNote;

  @override
  State<NoteView> createState() => _NoteViewState();
}

class _NoteViewState extends State<NoteView> {
  final HomeController _controller = Get.find<HomeController>();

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
                  onPressed: _showAddNote,
                ),
              ),
              yHeight(24.h),
              Expanded(
                child: GetBuilder<HomeController>(
                  builder: (controller) {
                    final notes =
                        controller.noteListModel?.data?.data ?? <Dataed>[];
                    if (notes.isEmpty) {
                      return const Center(
                        child: AppText(
                          text: 'No notes found',
                          color: AppColors.grey929292,
                        ),
                      );
                    }
                    return ListView.separated(
                      itemCount: notes.length,
                      separatorBuilder: (context, index) => yHeight(14.h),
                      itemBuilder: (context, index) =>
                          _noteCard(notes[index], index),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showAddNote() async {
    widget.onAddNote?.call();
    final note =
        await showModalBottomSheet<
          ({String title, String date, String time, String description})
        >(
          context: context,
          isScrollControlled: true,
          useSafeArea: true,
          backgroundColor: AppColors.backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          clipBehavior: Clip.antiAlias,
          builder: (_) => const _AddNoteSheet(),
        );
    if (note != null && mounted) {
      await _controller.fetchNotes();
    }
  }

  Widget _noteCard(Dataed note, int index) {
    final createdAt = DateTime.tryParse(note.createdAt ?? '')?.toLocal();
    final dateTime = createdAt == null
        ? ''
        : '${DateFormat('MMM d, yyyy').format(createdAt)}   •   ${DateFormat('hh:mm a').format(createdAt)}';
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
                      text: note.title.toString().capitalize ?? '',
                      textSize: 16.spMin,
                      fontWeight: FontWeight.w500,
                      lineHeight: 1.3,
                    ),
                    yHeight(3.h),
                    AppText(
                      text: dateTime,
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
                onPressed: note.id == null
                    ? null
                    : () async {
                        await _controller.deleteNotes(note.id.toString());
                        await _controller.fetchNotes();
                        widget.onDeleteNote?.call(index);
                      },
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
            text: note.description ?? '',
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

class _AddNoteSheet extends StatefulWidget {
  const _AddNoteSheet();

  @override
  State<_AddNoteSheet> createState() => _AddNoteSheetState();
}

class _AddNoteSheetState extends State<_AddNoteSheet> {
  final HomeController _controller = Get.find<HomeController>();
  DateTime? _reminderAt;

  @override
  void initState() {
    super.initState();
    _controller.clearNoteFields();
  }

  Future<void> _pickReminder() async {
    FocusScope.of(context).unfocus();
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _reminderAt ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 10, 12, 31),
      builder: _reminderPickerTheme,
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_reminderAt ?? now),
      builder: _reminderPickerTheme,
    );
    if (time == null || !mounted) return;
    _reminderAt = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    _controller.noteReminderController.text = DateFormat(
      'MMM d, yyyy • hh:mm a',
    ).format(_reminderAt!);
  }

  Widget _reminderPickerTheme(BuildContext context, Widget? child) {
    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: const ColorScheme.dark(
          primary: AppColors.amaranth,
          onPrimary: AppColors.white,
          surface: AppColors.black,
          onSurface: AppColors.white,
        ),
        datePickerTheme: const DatePickerThemeData(
          backgroundColor: AppColors.black,
          surfaceTintColor: Colors.transparent,
        ),
        timePickerTheme: const TimePickerThemeData(
          backgroundColor: AppColors.black,
        ),
      ),
      child: child!,
    );
  }

  Future<void> _save() async {
    final saved = await _controller.addNotes(reminderAt: _reminderAt);
    if (!saved || !mounted) return;
    final now = DateTime.now();
    Navigator.of(context).pop((
      title: _controller.noteTitleController.text.trim(),
      date: DateFormat('MMM d, yyyy').format(now),
      time: DateFormat('hh:mm a').format(now),
      description: _controller.noteDescriptionController.text.trim(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(15.w, 12.h, 15.w, 20.h),
          child: Form(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: AppText(
                        text: 'Add Note',
                        textSize: 18.spMin,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(
                        Icons.highlight_off,
                        color: AppColors.white,
                        size: 26.w,
                      ),
                    ),
                  ],
                ),
                yHeight(12.h),
                CustomTextField(
                  controller: _controller.noteTitleController,
                  label: 'Title',
                  hintText: 'Enter Note Title...',
                  textInputAction: TextInputAction.next,
                ),
                yHeight(14.h),
                CustomTextField(
                  controller: _controller.noteReminderController,
                  label: 'Reminder (Optional)',
                  hintText: 'Select date & time',
                  readOnly: true,
                  onTap: _pickReminder,
                  suffixIcon: Icon(
                    Icons.calendar_month_outlined,
                    color: AppColors.white,
                    size: 18.w,
                  ),
                ),
                yHeight(14.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 16.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.black0D1114,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: AppColors.white.withValues(alpha: 0.06),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppText(
                        text: 'Description',
                        fontWeight: FontWeight.w600,
                      ),
                      yHeight(10.h),
                      TextFormField(
                        controller: _controller.noteDescriptionController,
                        minLines: 6,
                        maxLines: 6,
                        keyboardType: TextInputType.multiline,
                        cursorColor: AppColors.white,
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 16.spMin,
                          fontFamily: AppStrings.fontFamilyManrope,
                        ),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          hintText: 'Write you notes here...',
                          hintStyle: TextStyle(
                            color: AppColors.grey929292,
                            fontSize: 16.spMin,
                            fontFamily: AppStrings.fontFamilyManrope,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                yHeight(25.h),
                Row(
                  children: [
                    Expanded(
                      child: CommonButton(
                        title: 'Cancel',
                        backgroundColor: AppColors.black0D1114,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                    xWidth(16.w),
                    Expanded(
                      child: CommonButton(title: 'Save Note', onPressed: _save),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
