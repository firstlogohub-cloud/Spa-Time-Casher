import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../../../../core/constants/app_colors.dart';
import '../../../../../../../../core/constants/size_manager.dart';
import '../../../../../../../../core/constants/spacing.dart';
import '../../../../data/models/quick_requests_response_model/quick_requests_response_model.dart';

class QuickCustomerMap extends StatelessWidget {
  final QuickMapPointModel? location;
  final bool isLoading;

  const QuickCustomerMap({super.key, required this.location, required this.isLoading});

  static const double _zoom = 15;

  @override
  Widget build(BuildContext context) {
    final lat = location?.lat;
    final lng = location?.lng;

    final Widget child;
    if (lat != null && lng != null) {
      final point = LatLng(lat, lng);
      final map = FlutterMap(
        options: MapOptions(
          initialCenter: point,
          initialZoom: _zoom,
          interactionOptions: const InteractionOptions(flags: InteractiveFlag.none),
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.spatime.cashier',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: point,
                width: Sizes.size40.w,
                height: Sizes.size40.w,
                alignment: Alignment.topCenter,
                child: Icon(
                  Icons.location_on,
                  size: Sizes.size40.w,
                  color: AppColors.primaryColor,
                ),
              ),
            ],
          ),
         /// const SimpleAttributionWidget(source: Text('OpenStreetMap contributors')),
        ],
      );
      child = Stack(
        children: [
          map,
          PositionedDirectional(
            top: Sizes.size8.h,
            end: Sizes.size8.w,
            child: Container(
              padding: EdgeInsets.all(Sizes.size6.w),
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(SizeManager.s8),
                border: Border.all(color: AppColors.d6gray),
              ),
              child: Icon(
                Icons.open_in_new_rounded,
                size: Sizes.size16.w,
                color: AppColors.primaryColor,
              ),
            ),
          ),
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: InkWell(onTap: () => _openInMaps(lat, lng)),
            ),
          ),
        ],
      );
    } else if (isLoading) {
      child = Center(
        child: CircularProgressIndicator(color: AppColors.primaryColor),
      );
    } else {
      return const SizedBox.shrink();
    }

    return Container(
      height: Sizes.size180.h,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(SizeManager.s16),
        border: Border.all(color: AppColors.d6gray),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }

  static Future<void> _openInMaps(double lat, double lng) async {
    final native = Platform.isIOS
        ? Uri.parse('https://maps.apple.com/?q=$lat,$lng')
        : Uri.parse('geo:$lat,$lng?q=$lat,$lng');
    final web = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=$lat,$lng');

    try {
      if (await launchUrl(native, mode: LaunchMode.externalApplication)) return;
    } catch (_) {
    }
    await launchUrl(web, mode: LaunchMode.externalApplication);
  }
}
