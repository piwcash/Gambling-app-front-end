import 'package:cached_network_image/cached_network_image.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomCacheNetworkImage extends StatelessWidget {
  final String img;
  final double? size;
  final double? height;
  final double? width;
  final Color? backgroundColor;
  final Color? color;
  final Widget? progressIndicator;

  final double imageRadius;
  final BoxFit? fit;

  const CustomCacheNetworkImage({
    super.key,
    required this.img,
    this.size,
    this.height,
    this.backgroundColor,
    this.width,
    this.fit,
    this.color,
    this.progressIndicator,
    required this.imageRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ((img == '') || (img == '-') || (img.isEmpty))
        ? SizedBox(
            width: width,
            height: height,
            child: CircleAvatar(
              radius: imageRadius,
              backgroundColor: backgroundColor ?? Colors.grey,
              child: SvgPicture.asset(
                AppAssets.iconsDummyImg,
                width: size,
                height: size,
                colorFilter: ColorFilter.mode(
                  AppColors.black.withValues(alpha: .5),
                  BlendMode.srcIn,
                ),
              ),
            ),
          )
        : Container(
            width: width,
            height: height,
            alignment: Alignment.center,
            child: img.contains(".svg")
                ? SvgPicture.network(
                    img,
                    placeholderBuilder: (context) => const Icon(Icons.error),
                    // placeholderBuilder: (context) => const Icon(Icons.error),
                  )
                : CachedNetworkImage(
                    fit: fit,
                    imageUrl: img,
                    imageBuilder: (context, imageProvider) => Container(
                      height: height,
                      width: width,
                      decoration: BoxDecoration(
                        color: color ?? Colors.white,
                        borderRadius: BorderRadius.circular(imageRadius),
                        image: DecorationImage(
                          image: imageProvider,
                          fit: fit ?? BoxFit.cover,
                        ),
                      ),
                    ),
                    progressIndicatorBuilder: (context, url, downloadProgress) {
                      return progressIndicator ??
                          SizedBox(
                            height: height,
                            width: width,
                            child: Center(
                              child: CircularProgressIndicator(
                                value: downloadProgress.progress,
                                backgroundColor: Colors.red,
                              ),
                            ),
                          );
                    },
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
          );
  }
}
