import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sportbetting/app/constants/app_assets.dart';
import 'package:sportbetting/app/constants/app_colors.dart';

enum ImageShape { circle, rectangle, roundedRectangle }

class CustomCacheNetworkImage extends StatelessWidget {
  final String img;

  /// Size controls
  final double? width;
  final double? height;
  final double? size;

  /// Styling
  final Color? backgroundColor;
  final Color? color;
  final double borderRadius;
  final ImageShape shape;
  final BoxFit fit;

  /// Widgets
  final Widget? progressIndicator;
  final Widget? errorWidget;

  const CustomCacheNetworkImage({
    super.key,
    required this.img,
    this.width,
    this.height,
    this.size,
    this.backgroundColor,
    this.color,
    this.progressIndicator,
    this.errorWidget,
    this.borderRadius = 12,
    this.shape = ImageShape.roundedRectangle,
    this.fit = BoxFit.cover,
  });

  bool get _isEmpty => img.isEmpty || img == '-' || img.trim().isEmpty;

  @override
  Widget build(BuildContext context) {
    final double finalWidth = width ?? size ?? 40;
    final double finalHeight = height ?? size ?? 40;

    return SizedBox(
      width: finalWidth,
      height: finalHeight,
      child: _isEmpty ? _buildPlaceholder() : _buildImage(),
    );
  }

  /// ---------------- PLACEHOLDER ----------------
  Widget _buildPlaceholder() {
    return _wrapShape(
      child: Center(
        child: SvgPicture.asset(
          AppAssets.imagesUserPhoto,
          width: size ?? 24,
          height: size ?? 24,
          colorFilter: ColorFilter.mode(
            AppColors.black.withValues(alpha: .5),
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }

  /// ---------------- IMAGE ----------------
  Widget _buildImage() {
    if (img.toLowerCase().endsWith('.svg')) {
      return _wrapShape(
        child: SvgPicture.network(
          img,
          fit: fit,
          placeholderBuilder: (_) => errorWidget ?? const Icon(Icons.error),
        ),
      );
    }

    return CachedNetworkImage(
      imageUrl: img,
      fit: fit,
      progressIndicatorBuilder: (_, _, progress) =>
          progressIndicator ??
          Center(child: CircularProgressIndicator(value: progress.progress)),
      errorWidget: (_, _, _) => errorWidget ?? const Icon(Icons.error),
      imageBuilder: (_, imageProvider) {
        return _wrapShape(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: color ?? Colors.white,
              image: DecorationImage(image: imageProvider, fit: fit),
            ),
          ),
        );
      },
    );
  }

  /// ---------------- SHAPE HANDLER ----------------
  Widget _wrapShape({required Widget child}) {
    switch (shape) {
      case ImageShape.circle:
        return ClipOval(
          child: Container(color: backgroundColor ?? Colors.grey, child: child),
        );

      case ImageShape.rectangle:
        return Container(color: backgroundColor ?? Colors.grey, child: child);

      case ImageShape.roundedRectangle:
        return ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: Container(color: backgroundColor ?? Colors.grey, child: child),
        );
    }
  }
}
