import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/network/error/failure.dart';

import '../../data/models/previous_bookings_response_model/previous_bookings_response_model.dart';
import '../repositories/previous_bookings_repository.dart';

@lazySingleton
class GetPreviousBookingsUseCase {
  final PreviousBookingsRepository _previousBookingsRepository;

  GetPreviousBookingsUseCase(this._previousBookingsRepository);

  Future<Either<Failure, PreviousBookingsResponseModel>> call(int centerId) => _previousBookingsRepository.getPreviousBookings(centerId);
}
