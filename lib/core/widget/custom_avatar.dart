
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../utils/extension/num_extension.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';

class CustomAvatar extends StatelessWidget {
  final String? imageUrl;
  double width;
  double height;
  double radius;
   CustomAvatar({this.imageUrl, this.width = 52, this.height = 52,this.radius=0, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width.w,
      height: height.w,
      decoration: BoxDecoration(
        color: AppColors.edGrayColor,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppColors.d6gray),
      ),
      clipBehavior: Clip.antiAlias,
      child: imageUrl != null && imageUrl!.isNotEmpty
          ? CachedNetworkImage(
        imageUrl: imageUrl!,
        fit: BoxFit.cover,
        placeholder: (_, __) => Icon(Icons.person, color: AppColors.gray89, size: FontManager.f28),
        errorWidget: (_, __, ___) => Icon(Icons.person, color: AppColors.gray89, size: FontManager.f28),
      )
          : Icon(Icons.person, color: AppColors.gray89, size: FontManager.f28),
    );
  }
}