import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/modules/widgets/app_text.dart';
import 'package:capturepro/app/modules/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/context_extensions.dart';

class CustomDropdownTitleTextfield<T> extends StatefulWidget {
  final String title;
  final String? hintText;
  final int? maxLines;
  final int? minLines;
  final double? borderRadius;
  final bool? hideTitle;
  final int? maxLength;
  final String? Function(String?)? validator;

  final TextEditingController controller;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool? readOnly;
  final bool? isVisible;

  final void Function()? onTapSuffixIcon;
  final void Function()? onTapOnTextfield;

  final bool isDropdown;
  final List<CustomDropdownItem<T>>? dropdownItems;
  final T? dropdownValue;
  final void Function(T?)? onDropdownChanged;

  final double? dropdownMaxHeight;
  final BorderRadius? dropdownBorderRadius;
  final Color? dropdownBackgroundColor;
  final Color? selectedItemColor;
  final Widget Function(T item, bool isSelected)? itemBuilder;

  const CustomDropdownTitleTextfield({
    super.key,
    required this.controller,
    required this.title,
    this.suffixIcon,
    this.hideTitle,
    this.onTapSuffixIcon,
    this.prefixIcon,
    this.maxLength,
    this.hintText,
    this.maxLines,
    this.minLines,
    this.readOnly,
    this.borderRadius,
    this.isVisible,
    this.validator,
    this.onTapOnTextfield,
    this.isDropdown = false,
    this.dropdownItems,
    this.dropdownValue,
    this.onDropdownChanged,
    this.dropdownMaxHeight,
    this.dropdownBorderRadius,
    this.dropdownBackgroundColor,
    this.selectedItemColor,
    this.itemBuilder, void Function()? onTap,
  });

  @override
  State<CustomDropdownTitleTextfield<T>> createState() =>
      _CustomDropdownTitleTextfieldState<T>();
}

class _CustomDropdownTitleTextfieldState<T>
    extends State<CustomDropdownTitleTextfield<T>> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isOpen = false;

  @override
  void dispose() {
    // ✅ Clean up overlay without calling setState
    _overlayEntry?.remove();
    _overlayEntry?.dispose();
    _overlayEntry = null;
    super.dispose();
  }

  void _toggleDropdown() {
    if (_isOpen) {
      _removeOverlay();
    } else {
      _showOverlay();
    }
  }

  void _showOverlay() {
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
    if (mounted) {
      setState(() => _isOpen = true);
    }
  }

  void _removeOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry!.dispose();
      _overlayEntry = null;
    }

    // ✅ Only call setState if widget is still mounted
    if (mounted) {
      setState(() {
        _isOpen = false;
      });
    }
  }

  OverlayEntry _createOverlayEntry() {
    RenderBox renderBox = context.findRenderObject() as RenderBox;
    var size = renderBox.size;

    return OverlayEntry(
 main
      builder: (context) => GestureDetector(
        onTap: () {
          if (mounted) {
            _removeOverlay();
          }
        },
        behavior: HitTestBehavior.translucent,
        child: Stack(
          children: [
            Positioned(
              width: size.width,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                child: Material(
                  elevation: 1,
                  borderRadius:
                      widget.dropdownBorderRadius ??
                      BorderRadius.circular(12.r),
                  child: Container(
                    constraints: BoxConstraints(
                      maxHeight: widget.dropdownMaxHeight ?? 200.h,
                    ),
                    decoration: BoxDecoration(
                      color: widget.dropdownBackgroundColor ?? AppColors.white,
                      borderRadius:
                          widget.dropdownBorderRadius ??
                          BorderRadius.circular(12.r),
                      border: Border.all(color: AppColors.greyE5E7EB),
                    ),
                    child: ClipRRect(
                      borderRadius:
                          widget.dropdownBorderRadius ??
                          BorderRadius.circular(12.r),
                      child: ListView(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        children: widget.dropdownItems!.map((item) {
                          final isSelected = item.value == widget.dropdownValue;
      builder: (context) =>
          GestureDetector(
            onTap: () {
              if (mounted) {
                _removeOverlay();
              }
            },
            behavior: HitTestBehavior.translucent,
            child: Stack(
              children: [
                Positioned(
                  width: size.width,
                  child: CompositedTransformFollower(
                    link: _layerLink,
                    showWhenUnlinked: false,

                    child: Material(
                      elevation: 1,
                      borderRadius: widget.dropdownBorderRadius ??
                          BorderRadius.circular(12.r),
                      child: Container(
                        constraints: BoxConstraints(
                          maxHeight: widget.dropdownMaxHeight ?? 200.h,
                        ),
                        decoration: BoxDecoration(
                          color: widget.dropdownBackgroundColor ??
                              AppColors.white,
                          borderRadius: widget.dropdownBorderRadius ??
                              BorderRadius.circular(12.r),
                          border: Border.all(color: AppColors.greyE5E7EB),
                        ),
                        child: ClipRRect(
                          borderRadius: widget.dropdownBorderRadius ??
                              BorderRadius.circular(12.r),
                          child: ListView(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            children: widget.dropdownItems!.map((item) {
                              final isSelected = item.value ==
                                  widget.dropdownValue;


                              return InkWell(
                                onTap: () {
                                  widget.onDropdownChanged?.call(item.value);
                                  if (mounted) {
                                    _removeOverlay();
                                  }
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12.w,
                                    vertical: 12.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? (widget.selectedItemColor ??
                                        AppColors.blue101828.withOpacity(0.1))
                                        : Colors.transparent,
                                  ),
                                  child: widget.itemBuilder != null
                                      ? widget.itemBuilder!(
                                      item.value, isSelected)
                                      : _buildDefaultItem(item, isSelected),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
    );
  }

  Widget _buildDefaultItem(CustomDropdownItem<T> item, bool isSelected) {
    return Row(
      children: [
        if (item.icon != null) ...[
          item.icon!,
          SizedBox(width: 8.w),
        ],
        Expanded(
          child: Text(
            item.label,
            style: TextStyle(
              color: isSelected ? AppColors.blue101828 : AppColors.grey6A7282,
              fontSize: 12.sp,
              fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              fontFamily: AppStrings.fontFamilyRocGrotesk,
            ),
          ),
        ),
        if (isSelected)
          Icon(
            Icons.check,
            color: AppColors.blue101828,
            size: 16.sp,
          ),
      ],
    );
  }

  String _getSelectedLabel() {
    if (widget.dropdownValue == null) return '';
    final selectedItem = widget.dropdownItems?.firstWhere(
          (item) => item.value == widget.dropdownValue,
      orElse: () =>
          CustomDropdownItem(value: widget.dropdownValue as T, label: ''),
    );
    return selectedItem?.label ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: (widget.hideTitle == true) ? 0 : context.height * .01,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.hideTitle == true)
            ...{}
          else
            ...{
              AppText(
                text: widget.title,
                textSize: 16.spMin,
                fontWeight: FontWeight.w500,
                color: AppColors.blue101828,
                fontFamily: AppStrings.fontFamilyRocGrotesk,
              ),
              SizedBox(height: 8.h),
            },

          if (widget.isDropdown && widget.dropdownItems != null)
            CompositedTransformTarget(
              link: _layerLink,
              child: GestureDetector(
                onTap: _toggleDropdown,
                child: Container(
                  height: 40.h,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    border: Border.all(
                      color: _isOpen
                          ? AppColors.blue101828
                          : AppColors.greyE5E7EB, // ← Changed from greyD1D5DC
                      width: _isOpen ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(
                      widget.borderRadius ?? 12.r,
                    ),
                  ),
                  child: Row(
                    children: [
                      if (widget.prefixIcon != null) ...[
                        widget.prefixIcon!,
                        SizedBox(width: 8.w),
                      ],
                      Expanded(
                        child: Text(
                          widget.dropdownValue == null
                              ? (widget.hintText ?? '')
                              : _getSelectedLabel(),
                          style: TextStyle(
                            color: widget.dropdownValue == null
                                ? AppColors.grey6A7282
                                : AppColors.blue101828,
                            fontSize: 13.sp,
                            fontWeight: widget.dropdownValue == null
                                ? FontWeight.w400
                                : FontWeight.w400,
                            fontFamily: AppStrings.fontFamilyRocGrotesk,
                          ),
                        ),
                      ),
                      AnimatedRotation(
                        turns: _isOpen ? 0.5 : 0,
                        duration: const Duration(milliseconds: 200),
                        child: widget.suffixIcon ??
                            Icon(
                              Icons.keyboard_arrow_down,
                              color: AppColors.blue101828,
                              size: 20.sp,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            CustomTextFieldWidget(
              onTap: widget.onTapOnTextfield,
              readOnly: widget.readOnly,
              controller: widget.controller,
              maxLines: widget.maxLines,
              isObscure: widget.isVisible,
              suffixIcon: widget.suffixIcon,
              maxLength: widget.maxLength,
              prefixIcon: widget.prefixIcon,
              minLines: widget.minLines,
              validator: widget.validator,
              hintText: widget.hintText,
              onTapOnSuffixIcon: widget.onTapSuffixIcon,
            ),
        ],
      ),
    );
  }
}

class CustomDropdownItem<T> {
  final T value;
  final String label;
  final Widget? icon;
  final dynamic metadata;

  CustomDropdownItem({
    required this.value,
    required this.label,
    this.icon,
    this.metadata,
  });
}