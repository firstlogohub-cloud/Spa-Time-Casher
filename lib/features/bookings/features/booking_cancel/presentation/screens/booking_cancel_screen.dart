import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/app/router/app_route_navigator.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/core/widget/custom_app_bar.dart';
import 'package:spatime_cashier/core/widget/custom_empty_view.dart';
import 'package:spatime_cashier/core/widget/custom_error_view.dart';
import 'package:spatime_cashier/features/bookings/data/models/book_details_response_model/booking_details_response_model.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../app/router/app_routes.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../presentation/controllers/bookings_controller.dart';
import '../widgets/booking_cancel_body.dart';

// class BookingCancelScreen extends StatelessWidget {
//   final List<TodayOrder?> order;
//   BookingCancelScreen({super.key, required this.order});
class BookingCancelScreen extends ConsumerStatefulWidget {
  final int orderId;
  const BookingCancelScreen({super.key, required this.orderId});

  @override
  ConsumerState<BookingCancelScreen> createState() =>
      _BookingCancelScreenState();
}

class _BookingCancelScreenState extends ConsumerState<BookingCancelScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref
        .read(bookingsControllerProvider.notifier)
        .loadOrderDetails(widget.orderId));
  }

  @override
  Widget build(BuildContext context) {
    final bookingsState = ref.watch(bookingsControllerProvider);
    final status = bookingsState.detailsStatus;

    Widget body;
    if (status == NetworkState.error) {
      print('dddd${bookingsState.errorMessage}');
      body = CustomErrorView(
        message: bookingsState.errorMessage,
        onRetry: () => ref
            .read(bookingsControllerProvider.notifier)
            .loadOrderDetails(widget.orderId),
      );
    } else if (status == NetworkState.loading || status == NetworkState.idle) {
      body = Center(
        child: CircularProgressIndicator(color: AppColors.primaryColor),
      );
    } else if (bookingsState.orderDetails.isEmpty) {
      body = const CustomEmptyView();
    } else {
      body = const BookingCancelBody();
    }

    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) return;
          _onBack();
        },

      child: Scaffold(
          backgroundColor: AppColors.edGrayColor,
          appBar: CustomAppBar(
              title: LocaleKeys.booking.tr(), leading:  BackButton(onPressed: _onBack)),
          body: body),
    );
  }
  void _onBack() {
    ref.read(bookingsControllerProvider.notifier).loadTodayOrders();
    AppRouterNavigator.navigateTo(context, AppRoutes.home);
  }
}
