// import 'dart:nativewrappers/_internal/vm/lib/ffi_allocation_patch.dart';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/features/auth/data/model/login_response_model.dart';
import 'package:spatime_cashier/features/auth/domain/repositories/auth_repository.dart';
import 'package:spatime_cashier/features/auth/domain/usecases/login_usecase.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late LoginUseCase loginUseCase;
  late MockAuthRepository mockAuthRepository;

  const tUsername = "swaswa5338";
  const tPassword = "Aa@123";
  final tLoginResponse = LoginResponseModel();

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    loginUseCase = LoginUseCase(mockAuthRepository);
  });

  test('login test success', () async {
    when(() =>
            mockAuthRepository.login(username: tUsername, password: tPassword))
        .thenAnswer((_) async => Right(tLoginResponse));

    final result = await loginUseCase(username: tUsername, password: tPassword);

    expect(result, Right(tLoginResponse));
    verify(() =>
            mockAuthRepository.login(username: tUsername, password: tPassword))
        .called(1);
    verifyNoMoreInteractions(mockAuthRepository);

  });

  test('login test failure', () async {
    final tFailure = ServerFailure(message: "ffff");

    when(() =>
            mockAuthRepository.login(username: tUsername, password: tPassword))
        .thenAnswer((_) async => Left(tFailure));

    final result = await loginUseCase(username: tUsername, password: tPassword);

    expect(result, Left(tFailure));
    verify(() =>
            mockAuthRepository.login(username: tUsername, password: tPassword))
        .called(1);
    verifyNoMoreInteractions(mockAuthRepository);
  });
}
