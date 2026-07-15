import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/auth_session_notifier.dart';
import '../../network/api_client.dart';
import '../../network/network_state_manager.dart';
import '../../service/hive_service.dart';
import '../di.dart';

part 'core_providers.g.dart';

@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) => getIt<ApiClient>();

@Riverpod(keepAlive: true)
NetworkStateNotifier networkStateNotifier(Ref ref) => getIt<NetworkStateNotifier>();

@Riverpod(keepAlive: true)
AuthSessionNotifier authSessionNotifier(Ref ref) => getIt<AuthSessionNotifier>();

@Riverpod(keepAlive: true)
HiveService hiveService(Ref ref) => getIt<HiveService>();

/// حالة الشبكة للـ UI — يعيد البناء عند تغيّر [NetworkStateNotifier].
final networkStateProvider = StateNotifierProvider<NetworkStateNotifier, NetworkUIStatus>((ref) {
  return ref.watch(networkStateNotifierProvider);
});
