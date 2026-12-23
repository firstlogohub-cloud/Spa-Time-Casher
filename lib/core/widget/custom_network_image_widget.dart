// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
//
// import '../utils/extension/num_extension.dart';
// class CustomNetworkImageWidget extends StatelessWidget {
//   final String? imageUrl;
//   const CustomNetworkImageWidget({super.key, this. imageUrl});
//
//   @override
//   Widget build(BuildContext context) {
//     if (imageUrl != null && imageUrl?.isNotEmpty==true) {
//       return  SliverToBoxAdapter(
//         child: CachedNetworkImage(
//           imageUrl:
//           "https://spa-time.net/uploads/centers/logos/KEVXAdwKw0IoGthygVjMT1Jz2Bz7xch6RnNmCsZ4.jpeg",
//           width: MediaQuery.sizeOf(context).width,
//           height: Sizes.size150.h,
//           fit: BoxFit.contain,
//         ),
//       );
//     }
//   }
// }
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../utils/extension/num_extension.dart';
import '../utils/image_url.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class CustomNetworkImageWidget extends StatelessWidget {
  final String? imageUrl;
  final double? height;
  final BoxFit fit;

  const CustomNetworkImageWidget({
    super.key,
    this.imageUrl,
    this.height = 150,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    // If no valid image URL, show placeholder
    final url = resolveImageUrl(imageUrl);
    if (url == null) {
      return SliverToBoxAdapter(
        child: Container(
          height: height?.h,
          width: MediaQuery.sizeOf(context).width,
          color: Colors.grey[200],
          child: const Center(
            child: Icon(Icons.image_not_supported, color: Colors.grey),
          ),
        ),
      );
    }
    return SliverToBoxAdapter(
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: CachedNetworkImage(
          imageUrl: url,
          width: double.infinity,
          fit: BoxFit.fitWidth,
          placeholder: (context, url) => Container(
            color: Colors.grey[200],
            child: const Center(child: CircularProgressIndicator()),
          ),
          errorWidget: (context, url, error) => Container(
            color: Colors.grey[200],
            child: const Center(
              child: Icon(Icons.error_outline, color: Colors.red),
            ),
          ),
        ),
      ),
    );
    // return SliverToBoxAdapter(
    //   child: CachedNetworkImage(
    //     imageUrl: imageUrl!,
    //     width: MediaQuery.sizeOf(context).width,
    //     height: height?.h,
    //     fit: fit,
    //     placeholder: (context, url) => Container(
    //       height: height?.h,
    //       width: MediaQuery.sizeOf(context).width,
    //       color: Colors.grey[200],
    //       child: const Center(child: CircularProgressIndicator()),
    //     ),
    //     errorWidget: (context, url, error) => Container(
    //       height: height?.h,
    //       width: MediaQuery.sizeOf(context).width,
    //       color: Colors.grey[200],
    //       child: const Center(
    //         child: Icon(Icons.error_outline, color: Colors.red),
    //       ),
    //     ),
    //   ),
    // );
  }
}