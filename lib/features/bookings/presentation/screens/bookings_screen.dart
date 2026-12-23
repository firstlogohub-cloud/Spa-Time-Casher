import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/core/widget/custom_app_bar.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/controllers/quick_requests_controller.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/widgets/quick_requests_body.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_tab_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/widgets/bookings_body.dart';
import 'package:spatime_cashier/features/bookings/presentation/widgets/bookings_tabs.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../core/navigation/controller/navigation_controller.dart';

class BookingsScreen extends ConsumerWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // When the user navigates back to the Bookings bottom tab, refresh the active sub-tab safely
    ref.listen<int>(
      navigationControllerProvider.select((s) => s.activeTab.index),
      (previous, current) {
        const bookingsIndex = 1;
        if (current == bookingsIndex &&
            previous != null &&
            previous != bookingsIndex) {
          final activeSubTab = ref.read(bookingsTabControllerProvider);
          if (activeSubTab == BookingsTab.today) {
            ref
                .read(bookingsControllerProvider.notifier)
                .loadTodayOrders(forceRefresh: true);
          } else {
            ref
                .read(quickRequestsControllerProvider.notifier)
                .loadRequests(forceRefresh: true);
          }
        }
      },
    );

    return Column(
      children: [
        CustomAppBar(
          title: LocaleKeys.bookings_tab.tr(),
          bottom: const BookingsTabs(),
        ),
        const Expanded(child: _BookingsTabView()),
      ],
    );
  }
}

/// Renders both sub-tabs with IndexedStack so tab switches never destroy
/// widgets mid-flight or trigger defunct element assertions.
class _BookingsTabView extends ConsumerWidget {
  const _BookingsTabView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = ref.watch(bookingsTabControllerProvider);
    return IndexedStack(
      index: tab == BookingsTab.today ? 0 : 1,
      children: const [
        BookingsBody(),
        QuickRequestsBody(),
      ],
    );
  }
}