import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/auth/auth_session_notifier.dart';
import '../../../../core/di/di.dart';
import '../../domain/usecases/login_usecase.dart';

part 'auth_providers.g.dart';

@Riverpod(keepAlive: true)
LoginUseCase loginUseCase(Ref ref) => getIt<LoginUseCase>();

@Riverpod(keepAlive: true)
AuthSessionNotifier authSessionNotifier(Ref ref) => getIt<AuthSessionNotifier>();
