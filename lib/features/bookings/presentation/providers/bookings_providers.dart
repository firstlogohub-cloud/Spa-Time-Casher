import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/di.dart';
import '../../domain/usecases/get_order_details_usecase.dart';
import '../../domain/usecases/get_today_orders_usecase.dart';
import '../../domain/usecases/update_order_check_cashier_usecase.dart';
import '../../domain/usecases/update_order_status_usecase.dart';

part 'bookings_providers.g.dart';

@Riverpod(keepAlive: true)
GetTodayOrdersUseCase getTodayOrdersUseCase(Ref ref) =>
    getIt<GetTodayOrdersUseCase>();

@Riverpod(keepAlive: true)
GetOrderDetailsUseCase getOrderDetailsUseCase(Ref ref) =>
    getIt<GetOrderDetailsUseCase>();

@Riverpod(keepAlive: true)
UpdateOrderStatusUseCase updateOrderStatusUseCase(Ref ref) =>
    getIt<UpdateOrderStatusUseCase>();


@Riverpod(keepAlive: true)
      UpdateOrderCheckCashierUseCase updateOrderCheckCashierUseCase(Ref ref) =>
    getIt<UpdateOrderCheckCashierUseCase>();


