import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/router/app_route_navigator.dart';
import '../../../app/router/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/service/push/cashier_push_service.dart';
import '../../../generated/locale_keys.g.dart';
import 'cashier_notifications_controller.dart';

/// The bell on Home: the unread count, and the way into the notifications.
/// The count is checked when it appears, when the app comes back, when a push
/// arrives and after the list is closed.
class NotificationsBell extends ConsumerStatefulWidget {
  const NotificationsBell({super.key, this.pushEvents});

  /// Pushes received while the app runs; the push service's by default.
  final Stream<Object?>? pushEvents;

  @override
  ConsumerState<NotificationsBell> createState() => _NotificationsBellState();
}

class _NotificationsBellState extends ConsumerState<NotificationsBell> {
  AppLifecycleListener? _lifecycle;
  StreamSubscription<Object?>? _pushes;

  void _refresh() =>
      ref.read(cashierUnreadNotificationsProvider.notifier).refresh();

  @override
  void initState() {
    super.initState();
    Future.microtask(_refresh);
    _lifecycle = AppLifecycleListener(onResume: _refresh);
    _pushes = (widget.pushEvents ?? CashierPushService.instance.events)
        .listen((_) => _refresh());
  }

  @override
  void dispose() {
    _lifecycle?.dispose();
    _pushes?.cancel();
    super.dispose();
  }

  Future<void> _open() async {
    await AppRouterNavigator.pushTo<void>(context, AppRoutes.notifications);
    if (mounted) _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final count = ref.watch(cashierUnreadNotificationsProvider) ?? 0;
    final label = count > 99 ? '99+' : '$count';
    return IconButton(
      key: const ValueKey('notifications-bell'),
      tooltip: count > 0
          ? LocaleKeys.notifications_unread_count.tr(args: [label])
          : LocaleKeys.notifications.tr(),
      onPressed: _open,
      icon: Badge(
        isLabelVisible: count > 0,
        backgroundColor: AppColors.primaryColor,
        label: Text(label, key: const ValueKey('notifications-bell-count')),
        child: Icon(
          Icons.notifications_none_outlined,
          color: AppColors.primaryColor,
        ),
      ),
    );
  }
}
