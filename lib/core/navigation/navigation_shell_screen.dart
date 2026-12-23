import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/bookings/features/quick_requests/presentation/controllers/quick_requests_controller.dart';
import '../../features/bookings/presentation/controllers/bookings_controller.dart';
import '../../features/bookings/presentation/screens/bookings_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/settings/screen/settings_screen.dart';
import '../service/push/cashier_push_service.dart';
import '../service/push/cashier_push_target.dart';
import 'bottom_navigation.dart';
import 'controller/navigation_controller.dart';

class NavigationShellScreen extends ConsumerStatefulWidget {
  const NavigationShellScreen({super.key});

  @override
  ConsumerState<NavigationShellScreen> createState() =>
      _NavigationShellScreenState();
}

class _NavigationShellScreenState extends ConsumerState<NavigationShellScreen> {
  final Set<int> _loadedTabs = {0};

  static const bookingsRefreshInterval = Duration(seconds: 30);
  Timer? _bookingsRefresh;
  StreamSubscription<CashierPushEvent>? _pushEvents;

  @override
  void initState() {
    super.initState();
    _bookingsRefresh = Timer.periodic(bookingsRefreshInterval, (_) {
      final lifecycle = WidgetsBinding.instance.lifecycleState;
      if (lifecycle != null && lifecycle != AppLifecycleState.resumed) return;
      ref.read(bookingsControllerProvider.notifier).refreshTodayOrdersSilently();
    });
    _pushEvents = CashierPushService.instance.events.listen(_onPush);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) CashierPushService.instance.openPendingTap();
    });
  }

  /// A push arrived or was tapped: refresh the list it is about now, and for a
  /// tapped quick request show the tab that lists quick requests.
  void _onPush(CashierPushEvent event) {
    if (!mounted) return;
    final target = event.target;
    if (target.refreshesBookings) {
      ref.read(bookingsControllerProvider.notifier).refreshTodayOrdersSilently();
    }
    if (target.refreshesQuickRequests) {
      ref.read(quickRequestsControllerProvider.notifier).refreshNow();
    }
    if (event.opened && target is QuickRequestsTarget) {
      ref
          .read(navigationControllerProvider.notifier)
          .changeTab(NavigationTab.bookings);
    }
  }

  @override
  void dispose() {
    _bookingsRefresh?.cancel();
    _pushEvents?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(bookingsControllerProvider, (_, __) {});
    ref.listen(quickRequestsControllerProvider, (_, __) {});
    final activeIndex =
        ref.watch(navigationControllerProvider).activeTab.index;
    _loadedTabs.add(activeIndex);

    return Scaffold(
      body: IndexedStack(
        index: activeIndex,
        children: [
          _loadedTabs.contains(0)
              ? const HomeScreen()
              : const SizedBox.shrink(),
          _loadedTabs.contains(1)
              ? const BookingsScreen()
              : const SizedBox.shrink(),
          _loadedTabs.contains(2)
              ? const SettingsScreen()
              : const SizedBox.shrink(),
        ],
      ),
      bottomNavigationBar: const AppBottomNavigationBar(),
    );
  }
}
