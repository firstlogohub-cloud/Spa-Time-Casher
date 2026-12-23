import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/constants/font_manager.dart';
import '../../../core/constants/spacing.dart';
import '../../../core/service/push/cashier_push_target.dart';
import '../../../core/theme/styles_manager.dart';
import '../../../core/utils/display_format.dart';
import '../../../core/widget/custom_app_bar.dart';
import '../../../core/widget/custom_empty_view.dart';
import '../../../core/widget/custom_error_view.dart';
import '../../../core/widget/custom_text.dart';
import '../../../generated/locale_keys.g.dart';
import '../data/cashier_notification.dart';
import 'cashier_notifications_controller.dart';

class CashierNotificationsScreen extends ConsumerStatefulWidget {
  const CashierNotificationsScreen({super.key});

  @override
  ConsumerState<CashierNotificationsScreen> createState() =>
      _CashierNotificationsScreenState();
}

class _CashierNotificationsScreenState
    extends ConsumerState<CashierNotificationsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(cashierNotificationsControllerProvider.notifier).load(),
    );
  }

  CashierNotificationsController get _controller =>
      ref.read(cashierNotificationsControllerProvider.notifier);

  void _showError(String? message) {
    if (message == null || !mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _open(CashierNotification notification) async {
    final marking = _controller.markRead(notification);
    if (CashierPushTarget.fromData(notification.data) != null) {
      await ref.read(notificationTargetOpenerProvider)(notification.data);
    }
    final error = await marking;
    _showError(
      error == null ? null : LocaleKeys.notifications_mark_read_failed.tr(),
    );
  }

  Future<void> _markAll() async {
    final error = await _controller.markAllRead();
    _showError(
      error == null ? null : LocaleKeys.notifications_mark_read_failed.tr(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(cashierNotificationsControllerProvider);
    return Scaffold(
      backgroundColor: AppColors.edGrayColor,
      appBar: CustomAppBar(
        title: LocaleKeys.notifications.tr(),
        leading: const BackButton(),
        actions: [
          IconButton(
            key: const ValueKey('notifications-mark-all'),
            tooltip: LocaleKeys.notifications_mark_all_read.tr(),
            onPressed: state.hasUnread && !state.markingAll ? _markAll : null,
            icon: Icon(
              Icons.done_all,
              color:
                  state.hasUnread ? AppColors.primaryColor : AppColors.c1Color,
            ),
          ),
        ],
      ),
      body: switch (state.status) {
        NetworkState.idle ||
        NetworkState.loading =>
          const Center(child: CircularProgressIndicator()),
        NetworkState.error => CustomErrorView(
            message: state.error,
            onRetry: _controller.load,
          ),
        NetworkState.success => RefreshIndicator(
            color: AppColors.primaryColor,
            onRefresh: () => _controller.load(keepList: true),
            child: state.items.isEmpty ? _empty() : _list(state),
          ),
      },
    );
  }

  Widget _empty() => LayoutBuilder(
        builder: (context, constraints) => ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: constraints.maxHeight,
              child: CustomEmptyView(
                icon: Icons.notifications_none_outlined,
                message: LocaleKeys.notifications_empty.tr(),
              ),
            ),
          ],
        ),
      );

  Widget _list(CashierNotificationsState state) {
    final showFooter =
        state.hasMore || state.loadingMore || state.loadMoreError != null;
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 300) _controller.loadMore();
        return false;
      },
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(
          horizontal: Sizes.size16.w,
          vertical: Sizes.size16.h,
        ),
        itemCount: state.items.length + (showFooter ? 1 : 0),
        separatorBuilder: (_, __) => SizedBox(height: Sizes.size10.h),
        itemBuilder: (context, index) {
          if (index == state.items.length) return _footer(state);
          final notification = state.items[index];
          return NotificationTile(
            notification: notification,
            onTap: () => _open(notification),
          );
        },
      ),
    );
  }

  Widget _footer(CashierNotificationsState state) {
    if (state.loadMoreError != null) {
      return Center(
        child: TextButton(
          onPressed: state.status == NetworkState.success && state.hasMore
              ? _controller.loadMore
              : () => _controller.load(keepList: true),
          child: Text(LocaleKeys.try_again.tr()),
        ),
      );
    }
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Sizes.size12.h),
      child: const Center(child: CircularProgressIndicator()),
    );
  }
}

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final CashierNotification notification;
  final VoidCallback onTap;

  (IconData, Color) get _icon {
    final type = notification.type ?? '';
    if (type == 'order_canceled') return (Icons.event_busy, AppColors.redColor);
    if (type.startsWith('quick_request')) {
      return (Icons.bolt, AppColors.primaryColor);
    }
    if (notification.orderId != null) {
      return (Icons.event_available, AppColors.green);
    }
    return (Icons.notifications_none_outlined, AppColors.gray89);
  }

  @override
  Widget build(BuildContext context) {
    final language = context.locale.languageCode == 'ar' ? 'ar' : 'en';
    final unread = notification.isUnread;
    final title = notification.title(language);
    final text =
        notification.text(language) ?? LocaleKeys.notification_untitled.tr();
    final (icon, iconColor) = _icon;
    final orderId = notification.orderId;

    return Material(
      key: ValueKey('notification-${notification.id}'),
      color: unread
          ? AppColors.primaryColor.withValues(alpha: 0.07)
          : AppColors.whiteColor,
      borderRadius: BorderRadius.circular(Sizes.size12.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(Sizes.size12.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(Sizes.size12.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: Sizes.size18.r,
                backgroundColor: iconColor.withValues(alpha: 0.12),
                child: Icon(icon, color: iconColor, size: Sizes.size18.r),
              ),
              Sizes.size12.w.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Sizes.size4.h,
                  children: [
                    if (title != null)
                      CustomText(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: StylesManager.bold(
                          fontSize: FontManager.f14,
                          color: AppColors.a4Color,
                        ),
                      ),
                    CustomText(
                      text,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: (unread
                          ? StylesManager.semiBold
                          : StylesManager.regular)(
                        fontSize: FontManager.f14,
                        color: AppColors.a4Color,
                      ),
                    ),
                    Row(
                      children: [
                        Flexible(
                          child: CustomText(
                            displayDate(notification.createdAt, fallback: ''),
                            maxLines: 1,
                            style: StylesManager.regular(
                              fontSize: FontManager.f12,
                              color: AppColors.gray89,
                            ),
                          ),
                        ),
                        if (orderId != null) ...[
                          Sizes.size8.w.horizontalSpace,
                          CustomText(
                            '${LocaleKeys.booking_number.tr()} ${ltrText('#$orderId')}',
                            maxLines: 1,
                            style: StylesManager.regular(
                              fontSize: FontManager.f12,
                              color: AppColors.gray89,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              if (unread) ...[
                Sizes.size8.w.horizontalSpace,
                Container(
                  key: const ValueKey('notification-unread-dot'),
                  margin: EdgeInsets.only(top: Sizes.size6.h),
                  width: Sizes.size8.r,
                  height: Sizes.size8.r,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
