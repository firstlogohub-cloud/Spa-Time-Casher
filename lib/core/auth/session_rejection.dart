import '../di/di.dart';
import 'auth_session_notifier.dart';

/// True once the backend has rejected the cashier's token (a confirmed
/// session-rejection code, see MainNetworkInterceptor). The router then
/// takes the cashier to the login screen, and no "session expired" message
/// is shown anywhere: screens skip the error of the request that was
/// rejected. Other errors are shown as before.
bool get sessionRejected =>
    getIt.isRegistered<AuthSessionNotifier>() &&
    getIt<AuthSessionNotifier>().sessionExpired;
