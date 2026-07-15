import 'package:dartz/dartz.dart';
import '../../../../../../core/network/error/failure.dart';
import '../../data/models/previous_bookings_response_model/previous_bookings_response_model.dart';

abstract class PreviousBookingsRepository {
   Future<Either<Failure,PreviousBookingsResponseModel>> getPreviousBookings(int centerId);


}
