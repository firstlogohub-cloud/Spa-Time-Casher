import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/font_manager.dart';
import '../../../../core/constants/spacing.dart';
import '../../../../core/theme/styles_manager.dart';
import '../../../../core/widget/custom_text.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../data/models/book_details_response_model/booking_details_response_model.dart';
import '../../features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';
import '../../features/quick_requests/features/quick_request_details/presentation/widgets/quick_customer_map.dart';
import '../utills/home_visit_location.dart';

/// For a home booking: where the specialist goes, as a map that opens in the
/// phone's maps app. Shows nothing for a center booking.
class HomeVisitLocationSection extends StatelessWidget {
  final TodayOrder? order;

  const HomeVisitLocationSection({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    if (!HomeVisitLocation.isHomeBooking(order)) return const SizedBox.shrink();
    final location = HomeVisitLocation.fromOrder(order);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Sizes.size8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            LocaleKeys.visit_location.tr(),
            style: StylesManager.medium(
              fontSize: FontManager.f14,
              color: AppColors.black,
            ),
          ),
          SizedBox(height: Sizes.size8.h),
          if (location != null)
            QuickCustomerMap(
              key: const ValueKey('home-visit-map'),
              location: QuickMapPointModel(
                lat: location.latitude,
                lng: location.longitude,
              ),
              isLoading: false,
            )
          else
            CustomText(
              LocaleKeys.visit_location_missing.tr(),
              key: const ValueKey('home-visit-location-missing'),
              style: StylesManager.regular(
                fontSize: FontManager.f12,
                color: AppColors.gray89,
              ),
            ),
        ],
      ),
    );
  }
}
