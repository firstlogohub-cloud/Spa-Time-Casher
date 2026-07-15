import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_colors.dart';
import '../../di/providers/core_providers.dart';
import '../../../generated/locale_keys.g.dart';
import '../network_state_manager.dart';

class NetworkStatusWrapper extends ConsumerWidget {
  final Widget child;

  const NetworkStatusWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final networkStatus = ref.watch(networkStateProvider);

    return Stack(
      children: [
        child,
        if (networkStatus != NetworkUIStatus.stable)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: _NetworkBanner(status: networkStatus),
            ),
          ),
      ],
    );
  }
}

class _NetworkBanner extends ConsumerStatefulWidget {
  final NetworkUIStatus status;

  const _NetworkBanner({required this.status});

  @override
  ConsumerState<_NetworkBanner> createState() => _NetworkBannerState();
}

class _NetworkBannerState extends ConsumerState<_NetworkBanner> {
  bool _isRetrying = false;

  Future<void> _retry() async {
    if (_isRetrying) return;

    setState(() => _isRetrying = true);
    try {
      await ref.read(apiClientProvider).retryPendingRequests();
    } finally {
      if (mounted) {
        setState(() => _isRetrying = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isConnectionLost = widget.status == NetworkUIStatus.connectionLost;
    final backgroundColor = isConnectionLost ? AppColors.yellow : AppColors.redColor;
    final textColor = isConnectionLost ? AppColors.black : AppColors.whiteColor;

    final message = isConnectionLost
        ? LocaleKeys.no_internet.tr()
        : LocaleKeys.session_expired.tr();

    return Material(
      elevation: 4,
      color: backgroundColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Icon(
              isConnectionLost ? Icons.wifi_off_rounded : Icons.lock_outline_rounded,
              color: textColor,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
              ),
            ),
            if (isConnectionLost)
              TextButton(
                onPressed: _isRetrying ? null : _retry,
                style: TextButton.styleFrom(foregroundColor: textColor),
                child: _isRetrying
                    ? SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2, color: textColor),
                      )
                    : Text(LocaleKeys.try_again.tr()),
              ),
          ],
        ),
      ),
    );
  }
}
