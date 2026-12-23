import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../app/router/app_router.dart';
import '../../../app/router/app_routes.dart';
import '../../../firebase_options.dart';
import '../../../generated/codegen_loader.g.dart';
import '../../../generated/locale_keys.g.dart';
import '../../auth/auth_session_notifier.dart';
import '../../di/di.dart';
import '../../network/api_client.dart';
import '../hive_service.dart';
import '../secure_storage_service.dart';
import 'cashier_notification_tap_router.dart';
import 'cashier_push_target.dart';
import 'cashier_push_token_registrar.dart';

void _log(String message) {
  if (kDebugMode) debugPrint('[CashierPush] $message');
}

/// Something a push told the open app: refresh lists, and when [opened] is
/// true the cashier tapped it.
class CashierPushEvent {
  const CashierPushEvent(this.target, {required this.opened});

  final CashierPushTarget target;
  final bool opened;
}

/// Android channel for every cashier notification (new bookings, quick
/// requests, package checkouts). Its id is also the FCM default channel in
/// AndroidManifest.xml (`@string/cashier_notification_channel_id`).
class CashierNotificationChannel {
  static const String id = 'spatime_cashier_orders';
  static const String smallIcon = 'ic_stat_notification';

  /// Device language text. Read from the generated translations directly:
  /// this also runs in the background isolate, where easy_localization is not
  /// loaded.
  static String text(String key) {
    final lang =
        Platform.localeName.toLowerCase().startsWith('ar') ? 'ar' : 'en';
    final value = CodegenLoader.mapLocales[lang]?[key] ??
        CodegenLoader.mapLocales['en']?[key];
    return value?.toString() ?? key;
  }

  static AndroidNotificationChannel get channel => AndroidNotificationChannel(
        id,
        text(LocaleKeys.push_channel_name),
        description: text(LocaleKeys.push_channel_description),
        importance: Importance.max,
      );

  static Future<FlutterLocalNotificationsPlugin> initialize({
    DidReceiveNotificationResponseCallback? onTap,
  }) async {
    final plugin = FlutterLocalNotificationsPlugin();
    await plugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings(smallIcon),
      ),
      onDidReceiveNotificationResponse: onTap,
    );
    await plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
    return plugin;
  }

  /// Draws [message] as a heads-up notification. The tap payload carries the
  /// data and the FCM message id, so a tap is opened once.
  static Future<void> show(
    FlutterLocalNotificationsPlugin plugin,
    RemoteMessage message,
  ) async {
    final text = notificationText(
      title: message.notification?.title,
      body: message.notification?.body,
      data: message.data,
      fallbackTitle: CashierNotificationChannel.text(LocaleKeys.spa_time_cashier),
    );
    if (text == null) return;
    final channel = CashierNotificationChannel.channel;
    final key = message.messageId ??
        '${message.data['order_id']}|${message.data['quick_request_id']}|'
            '${message.data['type']}';
    await plugin.show(
      key.hashCode & 0x7fffffff,
      text.title,
      text.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          channel.id,
          channel.name,
          channelDescription: channel.description,
          importance: Importance.max,
          priority: Priority.high,
          icon: smallIcon,
          styleInformation: BigTextStyleInformation(text.body),
        ),
      ),
      payload: jsonEncode({...message.data, _messageIdKey: message.messageId}),
    );
  }
}

const _messageIdKey = '_fcm_message_id';

/// Background / terminated messages (separate isolate). Only Android
/// data-only messages (new bookings) need drawing; everything else the system
/// shows itself.
@pragma('vm:entry-point')
Future<void> cashierPushBackgroundHandler(RemoteMessage message) async {
  if (!Platform.isAndroid) return;
  if (!shouldShowLocally(
    isAndroid: true,
    hasNotification: message.notification != null,
    inForeground: false,
  )) {
    return;
  }
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    final plugin = await CashierNotificationChannel.initialize();
    await CashierNotificationChannel.show(plugin, message);
  } catch (e) {
    _log('background display failed: ${e.runtimeType}');
  }
}

/// Firebase Cloud Messaging for the cashier app.
class CashierPushService {
  CashierPushService._();

  static final CashierPushService instance = CashierPushService._();

  static const _apnsTokenAttempts = 6;
  static const _apnsTokenRetryDelay = Duration(milliseconds: 500);
  static const _deleteTokenTimeout = Duration(seconds: 5);

  final StreamController<CashierPushEvent> _events =
      StreamController<CashierPushEvent>.broadcast();

  /// Pushes received or tapped while the app runs (the home shell refreshes
  /// its lists and switches tab from these).
  Stream<CashierPushEvent> get events => _events.stream;

  bool _initialized = false;
  late FirebaseMessaging _messaging;
  FlutterLocalNotificationsPlugin? _local;
  late CashierPushTokenRegistrar _registrar;
  late final CashierNotificationTapRouter _taps = CashierNotificationTapRouter(
    currentLocation: _currentLocation,
    hasSession: () async => await _session() != null,
    navigate: _navigate,
    onError: (e, _) => _log('could not open notification: ${e.runtimeType}'),
  );
  final Set<String> _shownIds = {};

  /// Call once from main() after dependency injection. Never throws: without
  /// Firebase (for example an Android build with no google-services.json) the
  /// app runs as before, without push.
  Future<void> initialize() async {
    if (_initialized) return;
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } catch (e) {
      _log('Firebase unavailable, push disabled: ${e.runtimeType}');
      return;
    }
    try {
      FirebaseMessaging.onBackgroundMessage(cashierPushBackgroundHandler);
      _messaging = FirebaseMessaging.instance;
      _registrar = CashierPushTokenRegistrar(
        apiClient: getIt<ApiClient>(),
        store: SecurePushRegistrationStore(getIt<FlutterSecureStorage>()),
        currentSession: _session,
        deviceType: Platform.isIOS ? 'ios' : 'android',
      );

      // Local notifications are only drawn on Android. On iOS the plugin would
      // take over the notification-center delegate from Firebase Messaging.
      if (Platform.isAndroid) {
        _local = await CashierNotificationChannel.initialize(
          onTap: (response) => _onLocalTap(response.payload),
        );
      }

      await _messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
      FirebaseMessaging.onMessage.listen(_onForegroundMessage);
      FirebaseMessaging.onMessageOpenedApp.listen(_onOpened);
      _messaging.onTokenRefresh.listen((token) {
        _log('token refreshed ${maskPushToken(token)}');
        unawaited(_registrar.register(token));
      });

      final auth = getIt<AuthSessionNotifier>();
      auth.onSignedIn = () => unawaited(syncToken(force: true));
      auth.beforeSignOut = unregister;

      _initialized = true;

      final initial = await _messaging.getInitialMessage();
      if (initial != null) _onOpened(initial);
      final launch = await _local?.getNotificationAppLaunchDetails();
      if (launch?.didNotificationLaunchApp ?? false) {
        _onLocalTap(launch?.notificationResponse?.payload);
      }

      unawaited(_requestPermissionAndSync());
    } catch (e, stack) {
      _log('initialization failed: $e');
      if (kDebugMode) debugPrintStack(stackTrace: stack);
    }
  }

  Future<void> _requestPermissionAndSync() async {
    try {
      final settings = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      _log('permission: ${settings.authorizationStatus.name}');
    } catch (e) {
      _log('permission request failed: ${e.runtimeType}');
    }
    await syncToken();
  }

  /// Registers this device with the backend when a usable session exists and
  /// the backend does not have this token yet ([force]: send anyway).
  Future<void> syncToken({bool force = false}) async {
    if (!_initialized) return;
    final token = await _deviceToken();
    await _registrar.register(token, force: force);
  }

  /// Before log out: remove the token on the server while the session still
  /// works, then delete it on this device in every case. If the server could
  /// not remove it (offline, expired session), the token it still holds is
  /// dead from now on, so a logged-out device no longer receives this
  /// cashier's pushes. The next login registers a fresh token.
  Future<void> unregister() async {
    if (!_initialized) return;
    if (!await _registrar.unregister()) {
      _log('server kept the token; deleting it on this device anyway');
    }
    try {
      await _messaging.deleteToken().timeout(_deleteTokenTimeout);
    } catch (e) {
      _log('could not delete FCM token: ${e.runtimeType}');
    }
  }

  /// Opens a tap that arrived while the app was starting. The home shell
  /// calls this once it is on screen.
  Future<void> openPendingTap() async {
    if (!_taps.hasPending) return;
    await WidgetsBinding.instance.endOfFrame;
    await _taps.openPending();
  }

  /// Opens what a notification from the in-app list is about, exactly as a
  /// tap on the same push would (its `data` is the push payload).
  Future<void> openNotificationData(Map<String, dynamic> data) =>
      _taps.open(data);

  Future<String?> _deviceToken() async {
    try {
      if (Platform.isIOS && !await _hasApnsToken()) {
        _log('APNs token not available yet; no FCM token');
        return null;
      }
      return await _messaging.getToken();
    } catch (e) {
      _log('getToken failed: ${e.runtimeType}');
      return null;
    }
  }

  Future<bool> _hasApnsToken() async {
    for (var i = 0; i < _apnsTokenAttempts; i++) {
      if (i > 0) await Future.delayed(_apnsTokenRetryDelay);
      if (await _messaging.getAPNSToken() != null) return true;
    }
    return false;
  }

  Future<CashierPushSession?> _session() async {
    try {
      final auth = getIt<AuthSessionNotifier>();
      return CashierPushSession.resolve(
        sessionExpired: auth.sessionExpired,
        jwt: await getIt<SecureStorageService>().readToken(),
        cashierId: getIt<HiveService>().readCashierId(),
        now: DateTime.now(),
      );
    } catch (_) {
      return null;
    }
  }

  void _onForegroundMessage(RemoteMessage message) {
    final target = CashierPushTarget.fromData(message.data);
    _log('foreground message: ${target ?? message.data['type']}');
    if (target != null) _events.add(CashierPushEvent(target, opened: false));

    final local = _local;
    if (local == null) return;
    if (!shouldShowLocally(
      isAndroid: Platform.isAndroid,
      hasNotification: message.notification != null,
      inForeground: true,
    )) {
      return;
    }
    final id = message.messageId;
    if (id != null && !_shownIds.add(id)) return;
    unawaited(CashierNotificationChannel.show(local, message));
  }

  void _onOpened(RemoteMessage message) {
    unawaited(_taps.onTap(message.messageId, message.data));
  }

  void _onLocalTap(String? payload) {
    if (payload == null || payload.isEmpty) return;
    try {
      final decoded = jsonDecode(payload);
      if (decoded is! Map) return;
      final data = Map<String, dynamic>.from(decoded);
      final id = data.remove(_messageIdKey)?.toString();
      unawaited(_taps.onTap(id, data));
    } catch (_) {}
  }

  void _navigate(CashierPushTarget target) {
    final router = AppRouter.router;
    switch (target) {
      case BookingTarget(:final orderId):
        router.push(AppRoutes.bookingDetails, extra: orderId);
      case QuickRequestsTarget():
        router.go(AppRoutes.home);
    }
    _events.add(CashierPushEvent(target, opened: true));
  }

  String? _currentLocation() {
    try {
      return AppRouter.router.routeInformationProvider.value.uri.path;
    } catch (_) {
      return null;
    }
  }
}
