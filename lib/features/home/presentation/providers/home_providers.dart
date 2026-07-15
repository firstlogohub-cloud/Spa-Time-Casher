import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:spatime_cashier/features/home/domain/usecases/set_offline_center_usecase.dart';

import '../../../../core/di/di.dart';
import '../../../../core/service/secure_storage_service.dart';
import '../../domain/usecases/get_home_data_usecase.dart';
import '../../domain/usecases/set_online_center_usecase.dart';

part 'home_providers.g.dart';

@Riverpod(keepAlive: true)
GetHomeDataUseCase getHomeDataUseCase(Ref ref) => getIt<GetHomeDataUseCase>();
@Riverpod(keepAlive: true)
SetOfflineCenterUseCase setOfflineCenterUseCase(Ref ref) => getIt<SetOfflineCenterUseCase>();
@Riverpod(keepAlive: true)
SetOnlineCenterUseCase setOnlineCenterUseCase(Ref ref) => getIt<SetOnlineCenterUseCase>();

@Riverpod(keepAlive: true)
SecureStorageService secureStorageService(Ref ref) => getIt<SecureStorageService>();
