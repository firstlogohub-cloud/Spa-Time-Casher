import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:spatime_cashier/features/settings/features/previous_bookings/domain/usecases/get_previous_bookings_usecase.dart';

import '../../../../../../core/di/di.dart';


part 'previous_bookings_providers.g.dart';

@Riverpod(keepAlive: true)
GetPreviousBookingsUseCase getPreviousBookingsUseCase(Ref ref) => getIt<GetPreviousBookingsUseCase>();
