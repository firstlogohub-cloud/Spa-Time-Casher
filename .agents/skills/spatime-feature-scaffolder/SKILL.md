---
name: spatime-feature-scaffolder
description: >
  Scaffold a new feature for the spa_time_cashier Flutter project following
  the exact Clean Architecture pattern already used in the project.
  Trigger this skill when the user asks to: add a new feature, scaffold a
  feature, create a new screen, add a new API endpoint integration, or
  generate boilerplate for a new domain area (e.g. "add payments feature",
  "scaffold reports", "create a new feature for X").
---

# SpaTime Cashier — Feature Scaffolder Skill

## Project Overview

**App name:** `spatime_cashier`  
**Architecture:** Clean Architecture (Data → Domain → Presentation)  
**State Management:** Riverpod (riverpod_annotation + riverpod_generator)  
**DI:** GetIt + Injectable  
**Models:** Freezed + json_serializable  
**Network:** Custom `ApiClient` (wraps Dio) — NEVER use Dio directly  
**Local Storage:** Hive + flutter_secure_storage  
**Navigation:** go_router  
**Localization:** easy_localization  

---

## Exact Project Structure

```
lib/
├── main.dart
├── app/
│   ├── app.dart
│   ├── router/           # go_router routes
│   ├── shell/            # Shell scaffold
│   └── language/         # Locale setup
├── core/
│   ├── auth/             # auth_session_notifier.dart
│   ├── config/           # App config (dev/prod JSON)
│   ├── constants/
│   │   ├── api_endpoints.dart      ← Add new endpoints HERE
│   │   ├── api_response_codes.dart
│   │   ├── app_assets.dart
│   │   ├── app_colors.dart
│   │   ├── app_constants.dart
│   │   ├── enums.dart              ← NetworkState enum lives here
│   │   ├── font_manager.dart
│   │   ├── size_manager.dart
│   │   └── spacing.dart
│   ├── di/
│   │   ├── di.dart                 ← getIt instance
│   │   ├── di.config.dart          ← AUTO-GENERATED (run build_runner)
│   │   └── providers/
│   │       └── core_providers.dart ← hiveServiceProvider etc.
│   ├── localization/
│   ├── models/
│   │   └── success_message_model/  ← Shared success response model
│   ├── navigation/
│   ├── network/
│   │   ├── api_client.dart         ← Abstract ApiClient interface
│   │   ├── base_response.dart      ← BaseResponse<T> + dataOrThrow
│   │   ├── network_state_manager.dart
│   │   ├── error/
│   │   ├── interceptors/
│   │   └── widgets/
│   ├── service/
│   ├── theme/
│   ├── utils/
│   └── widget/
└── features/
    └── {feature}/
        ├── data/
        │   ├── datasources/
        │   │   └── {feature}_remote_datasource.dart
        │   ├── models/
        │   │   └── {response_model}/
        │   │       └── {response_model}.dart  (+ .freezed.dart + .g.dart)
        │   └── repositories/
        │       └── {feature}_repository_impl.dart
        ├── domain/
        │   ├── repositories/
        │   │   └── {feature}_repository.dart
        │   └── usecases/
        │       ├── get_{entity}_usecase.dart
        │       ├── create_{entity}_usecase.dart
        │       └── ...
        └── presentation/
            ├── controllers/
            │   ├── {feature}_controller.dart
            │   ├── {feature}_controller.freezed.dart  (generated)
            │   ├── {feature}_controller.g.dart        (generated)
            │   └── {feature}_state.dart
            ├── providers/
            │   ├── {feature}_providers.dart
            │   └── {feature}_providers.g.dart         (generated)
            ├── screens/
            │   └── {feature}_screen.dart
            ├── widgets/
            └── utills/
```

---

## Code Patterns (copy exactly)

### 1. Remote Datasource

```dart
import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/models/success_message_model/success_message_model.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/base_response.dart';
import '../models/{response_model}/{response_model}.dart';

abstract class {Feature}RemoteDatasource {
  Future<{ResponseModel}> get{Entities}(int centerId);
  Future<SuccessMessageModel> create{Entity}(Map<String, dynamic> data);
}

@LazySingleton(as: {Feature}RemoteDatasource)
class {Feature}RemoteDatasourceImpl implements {Feature}RemoteDatasource {
  final ApiClient _apiClient;

  {Feature}RemoteDatasourceImpl(this._apiClient);

  @override
  Future<{ResponseModel}> get{Entities}(int centerId) async {
    final response = await _apiClient.request<{ResponseModel}>(
      url: ApiEndpoints.get{Entities},
      method: 'GET',
      queryParameters: {'center_id': centerId},
      fromJsonT: {ResponseModel}.fromJson,
    );
    return response.dataOrThrow;
  }

  @override
  Future<SuccessMessageModel> create{Entity}(Map<String, dynamic> data) async {
    final response = await _apiClient.request<SuccessMessageModel>(
      url: ApiEndpoints.create{Entity},
      method: 'POST',
      data: data,
      fromJsonT: SuccessMessageModel.fromJson,
    );
    return response.dataOrThrow;
  }
}
```

### 2. Repository Interface (Domain)

```dart
import 'package:dartz/dartz.dart';
import '../../../../core/network/error/failure.dart';

abstract class {Feature}Repository {
  Future<Either<Failure, {ResponseModel}>> get{Entities}(int centerId);
  Future<Either<Failure, SuccessMessageModel>> create{Entity}(Map<String, dynamic> data);
}
```

### 3. Repository Implementation

```dart
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/network/error/failure.dart';
import '../../data/datasources/{feature}_remote_datasource.dart';
import '../repositories/{feature}_repository.dart';

@LazySingleton(as: {Feature}Repository)
class {Feature}RepositoryImpl implements {Feature}Repository {
  final {Feature}RemoteDatasource _datasource;

  {Feature}RepositoryImpl(this._datasource);

  @override
  Future<Either<Failure, {ResponseModel}>> get{Entities}(int centerId) async {
    try {
      final result = await _datasource.get{Entities}(centerId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
```

### 4. UseCase

```dart
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/network/error/failure.dart';
import '../repositories/{feature}_repository.dart';

@lazySingleton
class Get{Entities}UseCase {
  final {Feature}Repository _repository;

  Get{Entities}UseCase(this._repository);

  Future<Either<Failure, {ResponseModel}>> call(int centerId) =>
      _repository.get{Entities}(centerId);
}
```

### 5. Providers (Riverpod)

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/di/di.dart';
import '../../domain/usecases/get_{entities}_usecase.dart';

part '{feature}_providers.g.dart';

@Riverpod(keepAlive: true)
Get{Entities}UseCase get{Entities}UseCase(Ref ref) =>
    getIt<Get{Entities}UseCase>();
```

### 6. State (part file)

```dart
part of '{feature}_controller.dart';

@freezed
class {Feature}State with _${Feature}State {
  const factory {Feature}State({
    @Default(NetworkState.idle) NetworkState {entities}Status,
    @Default([]) List<{Entity}Model> {entities},
    String? errorMessage,
  }) = _{Feature}State;
}
```

### 7. Controller

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/di/providers/core_providers.dart';
import '../../../../core/constants/enums.dart';
import '../providers/{feature}_providers.dart';

part '{feature}_state.dart';
part '{feature}_controller.freezed.dart';
part '{feature}_controller.g.dart';

@riverpod
class {Feature}Controller extends _${Feature}Controller {
  @override
  {Feature}State build() {
    Future.microtask(load{Entities});
    return const {Feature}State();
  }

  Future<void> load{Entities}() async {
    state = state.copyWith({entities}Status: NetworkState.loading, errorMessage: null);

    final centerId = ref.read(hiveServiceProvider).readCenterIdAsInt();
    if (centerId == null) {
      state = state.copyWith({entities}Status: NetworkState.error, errorMessage: 'Center ID not found');
      return;
    }

    final result = await ref.read(get{Entities}UseCaseProvider)(centerId);
    result.fold(
      (failure) => state = state.copyWith({entities}Status: NetworkState.error, errorMessage: failure.message),
      (data) => state = state.copyWith({entities}Status: NetworkState.success, {entities}: data.{entities} ?? []),
    );
  }
}
```

---

## Checklist When Scaffolding a Feature

1. `core/constants/api_endpoints.dart` → Add new endpoint constants
2. `data/models/` → Create response model with `@freezed` + `@JsonSerializable`
3. `data/datasources/` → Create remote datasource (abstract + impl with `@LazySingleton`)
4. `data/repositories/` → Create repository impl with `@LazySingleton`
5. `domain/repositories/` → Create abstract repository interface
6. `domain/usecases/` → Create one usecase per operation with `@lazySingleton`
7. `presentation/providers/` → Create Riverpod providers that pull from `getIt<>`
8. `presentation/controllers/` → Create controller + state (use `@riverpod`)
9. `presentation/screens/` → Create screen widget
10. Run: `flutter pub run build_runner build --delete-conflicting-outputs`

---

## Key Rules — NEVER Break These

- NEVER import `dio` directly in any feature file — use `ApiClient` only
- NEVER call repository or datasource from controller — use usecases only
- NEVER put Flutter imports in domain layer
- ALWAYS use `response.dataOrThrow` after `_apiClient.request<>()`
- ALWAYS register datasources/repos with `@LazySingleton`, usecases with `@lazySingleton`
- ALWAYS use `Either<Failure, T>` from `dartz` in domain and repository
- ALWAYS read `centerId` from `ref.read(hiveServiceProvider).readCenterIdAsInt()`
- ALWAYS run `build_runner` after adding new `@riverpod`, `@freezed`, or `@injectable` annotations

---

## NetworkState Enum Location

```dart
// lib/core/constants/enums.dart
enum NetworkState { idle, loading, success, error }
```

## ApiEndpoints Pattern

```dart
// lib/core/constants/api_endpoints.dart
static const String get{Entities} = '/api/{entities}';
static const String create{Entity} = '/api/{entity}/create';
```
