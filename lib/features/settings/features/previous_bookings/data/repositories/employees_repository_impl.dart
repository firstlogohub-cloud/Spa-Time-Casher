import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/employee_schedule_response_model/employee_schedule_response_model.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/employee_shifts_response_model/employee_shifts_response_model.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/set_employee_schedule_response_model/set_employee_schedule_response_model.dart';
import 'package:spatime_cashier/features/settings/features/previous_bookings/data/datasources/previous_bookings_remote_datasource.dart';
import 'package:spatime_cashier/features/settings/features/previous_bookings/data/models/previous_bookings_response_model/previous_bookings_response_model.dart';

import '../../domain/repositories/previous_bookings_repository.dart';

@LazySingleton(as: PreviousBookingsRepository)
class PreviousBookingsRepositoryImpl implements PreviousBookingsRepository {
  final PreviousBookingsRemoteDatasource _previousBookingsRemoteDatasource;
  PreviousBookingsRepositoryImpl(this._previousBookingsRemoteDatasource);



  @override
  Future<Either<Failure, PreviousBookingsResponseModel>> getPreviousBookings(int centerId) async{
    try {
      final data = await _previousBookingsRemoteDatasource.fetchPreviousBookings(centerId);
      return Right(data);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }

  }
}
