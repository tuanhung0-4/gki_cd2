import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

class CachedImageWidget extends StatelessWidget {
  final String imageUrl;
  final double height;
  final double width;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final bool isRounded;

  const CachedImageWidget({
    super.key,
    required this.imageUrl,
    this.height = 100,
    this.width = 100,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.isRounded = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Loading skeleton placeholder using shimmer
    Widget loadingPlaceholder() {
      return Shimmer.fromColors(
        baseColor: isDark ? Colors.grey[800]! : Colors.grey[300]!,
        highlightColor: isDark ? Colors.grey[700]! : Colors.grey[100]!,
        child: Container(
          height: height,
          width: width,
          color: isDark ? Colors.grey[800] : Colors.grey[300],
        ),
      );
    }

    // Error placeholder
    Widget errorPlaceholder() {
      return Container(
        height: height,
        width: width,
        color: isDark ? Colors.white12 : Colors.black12,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.image_not_supported_rounded,
              color: isDark ? Colors.white54 : Colors.black54,
              size: height > 150 ? 60 : 30,
            ),
            if (height > 120)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  'Không tải được ảnh',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.white54 : Colors.black54,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      );
    }

    // Apply border radius if specified
    Widget imageWidget = CachedNetworkImage(
      imageUrl: imageUrl,
      height: height,
      width: width,
      fit: fit,
      placeholder: (context, url) => loadingPlaceholder(),
      errorWidget: (context, url, error) => errorPlaceholder(),
      fadeInDuration: const Duration(milliseconds: 300),
      fadeOutDuration: const Duration(milliseconds: 300),
      memCacheHeight: height.toInt() * 2,
      memCacheWidth: width.toInt() * 2,
      httpHeaders: const {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
      },
    );

    if (borderRadius != null) {
      imageWidget = ClipRRect(
        borderRadius: borderRadius!,
        child: imageWidget,
      );
    } else if (isRounded) {
      imageWidget = ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: imageWidget,
      );
    }

    return imageWidget;
  }
}

