import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/di.dart';
import '../../domain/usecases/resolve_splash_destination_usecase.dart';

part 'splash_providers.g.dart';

@Riverpod(keepAlive: true)
ResolveSplashDestinationUseCase resolveSplashDestinationUseCase(Ref ref) {
  return getIt<ResolveSplashDestinationUseCase>();
}
