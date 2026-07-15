import 'package:injectable/injectable.dart';

import '../../../../core/auth/auth_session_notifier.dart';
import '../entities/splash_destination.dart';

@lazySingleton
class ResolveSplashDestinationUseCase {
  final AuthSessionNotifier _authSession;

  ResolveSplashDestinationUseCase(this._authSession);

  Future<SplashDestination> call() async {
    final hasSession = await _authSession.hasValidSession();
    return hasSession ? SplashDestination.home : SplashDestination.login;
  }
}
