import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../utils/extension/num_extension.dart';
import '../utils/image_url.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';

/// Builds the network image for a URL that already passed [resolveImageUrl].
typedef AvatarNetworkImageBuilder = Widget Function(
  String url,
  WidgetBuilder placeholder,
  WidgetBuilder error,
);

class CustomAvatar extends StatelessWidget {
  /// Raw value from the API (`photo_url`, `photo`, ...). May be null, empty,
  /// whitespace, relative or invalid; only a loadable URL reaches the network.
  final String? imageUrl;

  /// Tried in order when [imageUrl] is not usable (e.g. `photo` after
  /// `photo_url`).
  final List<String?> fallbackUrls;
  double width;
  double height;
  double radius;
  CustomAvatar({
    this.imageUrl,
    this.fallbackUrls = const [],
    this.width = 52,
    this.height = 52,
    this.radius = 0,
    super.key,
  });

  /// Test seam: widget tests replace this so they never wait on a real image
  /// download (CachedNetworkImage needs plugins that tests don't have).
  @visibleForTesting
  static AvatarNetworkImageBuilder networkImageBuilder = _cachedNetworkImage;

  static Widget _cachedNetworkImage(
    String url,
    WidgetBuilder placeholder,
    WidgetBuilder error,
  ) =>
      CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.cover,
        placeholder: (context, _) => placeholder(context),
        errorWidget: (context, _, __) => error(context),
      );

  @override
  Widget build(BuildContext context) {
    final url = firstImageUrl([imageUrl, ...fallbackUrls]);
    return Container(
      width: width.w,
      height: height.w,
      decoration: BoxDecoration(
        color: AppColors.edGrayColor,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppColors.d6gray),
      ),
      clipBehavior: Clip.antiAlias,
      child: url == null
          ? const DefaultEmployeeImage()
          : networkImageBuilder(
              url,
              (_) => const DefaultEmployeeImage(),
              (_) => const DefaultEmployeeImage(),
            ),
    );
  }
}

/// Shown when an employee has no usable image, while one loads, and when it
/// fails to load.
class DefaultEmployeeImage extends StatelessWidget {
  const DefaultEmployeeImage({super.key});

  @override
  Widget build(BuildContext context) => Center(
        child: Icon(
          Icons.person,
          color: AppColors.gray89,
          size: FontManager.f28,
        ),
      );
}
