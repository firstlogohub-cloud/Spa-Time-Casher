import 'dart:async';

import 'package:dartz/dartz.dart' show Either, Left;

import '../../../../../../core/network/error/failure.dart';

const quickRequestTimeLimit = Duration(seconds: 40);

Future<Either<Failure, T>> withinQuickRequestTimeLimit<T>(
  Future<Either<Failure, T>> call,
) =>
    call.timeout(
      quickRequestTimeLimit,
      onTimeout: () => Left(NetworkFailure()),
    );
