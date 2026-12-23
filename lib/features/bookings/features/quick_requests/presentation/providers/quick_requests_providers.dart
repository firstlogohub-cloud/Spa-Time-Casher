import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../../core/di/di.dart';
import '../../domain/usecases/quick_requests_usecases.dart';

part 'quick_requests_providers.g.dart';

@Riverpod(keepAlive: true)
GetQuickRequestsUseCase getQuickRequestsUseCase(Ref ref) =>
    getIt<GetQuickRequestsUseCase>();

@Riverpod(keepAlive: true)
GetQuickRequestDetailsUseCase getQuickRequestDetailsUseCase(Ref ref) =>
    getIt<GetQuickRequestDetailsUseCase>();

@Riverpod(keepAlive: true)
GetQuickRequestSpecialistsUseCase getQuickRequestSpecialistsUseCase(Ref ref) =>
    getIt<GetQuickRequestSpecialistsUseCase>();

@Riverpod(keepAlive: true)
SendQuickOfferUseCase sendQuickOfferUseCase(Ref ref) =>
    getIt<SendQuickOfferUseCase>();

@Riverpod(keepAlive: true)
AcceptQuickRequestUseCase acceptQuickRequestUseCase(Ref ref) =>
    getIt<AcceptQuickRequestUseCase>();

@Riverpod(keepAlive: true)
RejectQuickRequestUseCase rejectQuickRequestUseCase(Ref ref) =>
    getIt<RejectQuickRequestUseCase>();

@Riverpod(keepAlive: true)
WithdrawQuickOfferUseCase withdrawQuickOfferUseCase(Ref ref) =>
    getIt<WithdrawQuickOfferUseCase>();

@Riverpod(keepAlive: true)
IgnoreQuickRequestUseCase ignoreQuickRequestUseCase(Ref ref) =>
    getIt<IgnoreQuickRequestUseCase>();
