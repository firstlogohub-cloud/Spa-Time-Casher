import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/app/router/app_route_navigator.dart';
import 'package:spatime_cashier/core/widget/custom_app_bar.dart';
import 'package:spatime_cashier/core/widget/custom_empty_view.dart';
import 'package:spatime_cashier/core/widget/custom_error_view.dart';
import 'package:spatime_cashier/features/bookings/data/models/book_details_response_model/booking_details_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/controllers/my_ticketing_controller.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../app/router/app_routes.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/enums.dart';
import '../../../../presentation/controllers/bookings_controller.dart';
import '../widgets/booking_confirm_body.dart';

class BookingConfirmScreen extends ConsumerStatefulWidget {
  final int orderId;
  const BookingConfirmScreen({super.key, required this.orderId});

  @override
  ConsumerState<BookingConfirmScreen> createState() =>
      _BookingConfirmScreenState();
}

class _BookingConfirmScreenState extends ConsumerState<BookingConfirmScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref
        .read(bookingsControllerProvider.notifier)
        .loadOrderDetails(widget.orderId));
  }
// class BookingConfirmScreen extends StatelessWidget {
//   // final List<TodayOrder?> order;
//   final int orderId;
//   BookingConfirmScreen({super.key, required this. orderId,
//     //required this.order
//   });

  @override
  Widget build(BuildContext context) {
    final bookingsState = ref.watch(bookingsControllerProvider);
    final status = bookingsState.detailsStatus;

    Widget body;
    if (status == NetworkState.error) {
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
      body = const BookingConfirmBody();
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
            title: LocaleKeys.booking.tr(),
            leading:  BackButton(onPressed: (){
              ref.read(bookingsControllerProvider.notifier).loadTodayOrders();
              AppRouterNavigator.navigateTo(context, AppRoutes.home);
              //AppRouterNavigator.pushReplacement(context,AppRoutes.home);

              },),
          ),
          body: body),
    );
  }
  void _onBack() {
    ref.read(bookingsControllerProvider.notifier).loadTodayOrders();
    AppRouterNavigator.navigateTo(context, AppRoutes.home);
  }
}
