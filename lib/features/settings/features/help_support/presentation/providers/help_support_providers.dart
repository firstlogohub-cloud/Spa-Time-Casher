import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../../../core/di/di.dart';
import '../../domain/usecases/delete_account_usecase.dart';

part 'help_support_providers.g.dart';

@Riverpod(keepAlive: true)
DeleteAccountUseCase deleteAccountUseCase(Ref ref) => getIt<DeleteAccountUseCase>();
