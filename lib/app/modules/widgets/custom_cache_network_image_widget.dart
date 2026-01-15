import 'package:cached_network_image/cached_network_image.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// class CustomCacheNetworkImage extends StatelessWidget {
//   final String img;
//   final double? size;
//   final double? height;
//   final double? width;
//   final Color? backgroundColor;
//   final Color? color;
//   final Widget? progressIndicator;

//   final double imageRadius;
//   final BoxFit? fit;

//   const CustomCacheNetworkImage({
//     super.key,
//     required this.img,
//     this.size,
//     this.height,
//     this.backgroundColor,
//     this.width,
//     this.fit,
//     this.color,
//     this.progressIndicator,
//     required this.imageRadius,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ((img == '') || (img == '-') || (img.isEmpty))
//         ? SizedBox(
//             width: width,
//             height: height,
//             child: CircleAvatar(
//               radius: imageRadius,
//               backgroundColor: backgroundColor ?? Colors.grey,
//               child: SvgPicture.asset(
//                 AppAssets.iconsDummyImg,
//                 width: size,
//                 height: size,
//                 colorFilter: ColorFilter.mode(
//                   AppColors.black.withValues(alpha: .5),
//                   BlendMode.srcIn,
//                 ),
//               ),
//             ),
//           )
//         : Container(
//             width: width,
//             height: height,
//             alignment: Alignment.center,
//             child: img.contains(".svg")
//                 ? SvgPicture.network(
//                     img,
//                     placeholderBuilder: (context) => const Icon(Icons.error),
//                     // placeholderBuilder: (context) => const Icon(Icons.error),
//                   )
//                 : CachedNetworkImage(
//                     fit: fit,
//                     imageUrl: img,
//                     imageBuilder: (context, imageProvider) => Container(
//                       height: height,
//                       width: width,
//                       decoration: BoxDecoration(
//                         color: color ?? Colors.white,
//                         borderRadius: BorderRadius.circular(imageRadius),
//                         image: DecorationImage(
//                           image: imageProvider,
//                           fit: fit ?? BoxFit.cover,
//                         ),
//                       ),
//                     ),
//                     progressIndicatorBuilder: (context, url, downloadProgress) {
//                       return progressIndicator ??
//                           SizedBox(
//                             height: height,
//                             width: width,
//                             child: Center(
//                               child: CircularProgressIndicator(
//                                 value: downloadProgress.progress,
//                                 backgroundColor: Colors.red,
//                               ),
//                             ),
//                           );
//                     },
//                     errorWidget: (context, url, error) =>
//                         const Icon(Icons.error),
//                   ),
//           );
//   }
// }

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
          AppAssets.iconsDummyImg,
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
      progressIndicatorBuilder: (_, __, progress) =>
          progressIndicator ??
          Center(child: CircularProgressIndicator(value: progress.progress)),
      errorWidget: (_, __, ___) => errorWidget ?? const Icon(Icons.error),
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
