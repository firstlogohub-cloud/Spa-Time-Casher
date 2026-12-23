// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/data/datasources/auth_remote_datasource.dart'
    as _i161;
import '../../features/auth/data/repositories/auth_repository_impl.dart'
    as _i153;
import '../../features/auth/domain/repositories/auth_repository.dart' as _i787;
import '../../features/auth/domain/usecases/login_usecase.dart' as _i188;
import '../../features/bookings/data/datasources/bookings_remote_datasource.dart'
    as _i800;
import '../../features/bookings/data/repositories/bookings_repository_impl.dart'
    as _i124;
import '../../features/bookings/domain/repositories/bookings_repository.dart'
    as _i817;
import '../../features/bookings/domain/usecases/get_order_details_usecase.dart'
    as _i539;
import '../../features/bookings/domain/usecases/get_today_orders_usecase.dart'
    as _i626;
import '../../features/bookings/domain/usecases/update_order_check_cashier_usecase.dart'
    as _i540;
import '../../features/bookings/domain/usecases/update_order_status_usecase.dart'
    as _i795;
import '../../features/bookings/features/quick_requests/data/datasources/quick_requests_remote_datasource.dart'
    as _i136;
import '../../features/bookings/features/quick_requests/data/repositories/quick_requests_repository_impl.dart'
    as _i39;
import '../../features/bookings/features/quick_requests/domain/repositories/quick_requests_repository.dart'
    as _i897;
import '../../features/bookings/features/quick_requests/domain/usecases/quick_requests_usecases.dart'
    as _i513;
import '../../features/home/data/datasources/home_remote_datasource.dart'
    as _i278;
import '../../features/home/data/repositories/home_repository_impl.dart'
    as _i76;
import '../../features/home/domain/repositories/home_repository.dart' as _i0;
import '../../features/home/domain/usecases/get_home_data_usecase.dart'
    as _i1033;
import '../../features/home/domain/usecases/set_offline_center_usecase.dart'
    as _i150;
import '../../features/home/domain/usecases/set_online_center_usecase.dart'
    as _i444;
import '../../features/home/features/employees/data/datasources/employees_remote_datasource.dart'
    as _i152;
import '../../features/home/features/employees/data/repositories/employees_repository_impl.dart'
    as _i1027;
import '../../features/home/features/employees/domain/repositories/employees_repository.dart'
    as _i128;
import '../../features/home/features/employees/domain/usecases/get_employee_schedule_usecase.dart'
    as _i957;
import '../../features/home/features/employees/domain/usecases/get_employee_shifts_usecase.dart'
    as _i197;
import '../../features/home/features/employees/domain/usecases/set_employee_schedule_usecase.dart'
    as _i314;
import '../../features/home/features/employees/domain/usecases/set_online_offline_employee_usecase.dart'
    as _i867;
import '../../features/settings/features/help_support/data/datasources/help_support_remote_datasource.dart'
    as _i729;
import '../../features/settings/features/help_support/data/repositories/help_support_repository_impl.dart'
    as _i940;
import '../../features/settings/features/help_support/domain/repositories/help_support_repository.dart'
    as _i711;
import '../../features/settings/features/help_support/domain/usecases/delete_account_usecase.dart'
    as _i557;
import '../../features/settings/features/my_ticketing/data/datasources/my_ticketing_remote_datasource.dart'
    as _i344;
import '../../features/settings/features/my_ticketing/data/repositories/my_ticketing_repository_impl.dart'
    as _i964;
import '../../features/settings/features/my_ticketing/domain/repositories/my_ticketing_repository.dart'
    as _i725;
import '../../features/settings/features/my_ticketing/domain/usecases/add_cancel_ticket_reasons_usecase.dart'
    as _i268;
import '../../features/settings/features/my_ticketing/domain/usecases/get_my_cancel_ticket_reasons_usecase.dart'
    as _i793;
import '../../features/settings/features/my_ticketing/domain/usecases/get_my_ticketing_usecase.dart'
    as _i155;
import '../../features/settings/features/my_ticketing/domain/usecases/get_ticket_comments_usecase.dart'
    as _i424;
import '../../features/settings/features/my_ticketing/domain/usecases/send_comment_usecase.dart'
    as _i55;
import '../../features/settings/features/previous_bookings/data/datasources/previous_bookings_remote_datasource.dart'
    as _i971;
import '../../features/settings/features/previous_bookings/data/repositories/employees_repository_impl.dart'
    as _i27;
import '../../features/settings/features/previous_bookings/domain/repositories/previous_bookings_repository.dart'
    as _i754;
import '../../features/settings/features/previous_bookings/domain/usecases/get_previous_bookings_usecase.dart'
    as _i813;
import '../../features/splash/domain/usecases/resolve_splash_destination_usecase.dart'
    as _i464;
import '../auth/auth_session_notifier.dart' as _i745;
import '../network/api_client.dart' as _i557;
import '../network/network_state_manager.dart' as _i915;
import '../service/hive_service.dart' as _i651;
import '../service/secure_storage_service.dart' as _i142;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i915.NetworkStateNotifier>(
        () => _i915.NetworkStateNotifier());
    gh.lazySingleton<_i651.HiveService>(() => _i651.HiveService());
    gh.lazySingleton<_i558.FlutterSecureStorage>(
        () => registerModule.secureStorage);
    gh.lazySingleton<_i142.SecureStorageService>(
        () => _i142.SecureStorageService(gh<_i558.FlutterSecureStorage>()));
    gh.lazySingleton<_i745.AuthSessionNotifier>(() => _i745.AuthSessionNotifier(
          gh<_i142.SecureStorageService>(),
          gh<_i651.HiveService>(),
        ));
    gh.lazySingleton<_i464.ResolveSplashDestinationUseCase>(() =>
        _i464.ResolveSplashDestinationUseCase(gh<_i745.AuthSessionNotifier>()));
    gh.lazySingleton<_i557.ApiClient>(() => _i557.DioApiClient(
          gh<_i915.NetworkStateNotifier>(),
          gh<_i142.SecureStorageService>(),
          gh<_i745.AuthSessionNotifier>(),
        ));
    gh.lazySingleton<_i971.PreviousBookingsRemoteDatasource>(() =>
        _i971.PreviousBookingsRemoteDatasourceImpl(gh<_i557.ApiClient>()));
    gh.lazySingleton<_i136.QuickRequestsRemoteDatasource>(
        () => _i136.QuickRequestsRemoteDatasourceImpl(gh<_i557.ApiClient>()));
    gh.lazySingleton<_i278.HomeRemoteDataSource>(
        () => _i278.HomeRemoteDataSourceImpl(gh<_i557.ApiClient>()));
    gh.lazySingleton<_i161.AuthRemoteDataSource>(
        () => _i161.AuthRemoteDataSourceImpl(gh<_i557.ApiClient>()));
    gh.lazySingleton<_i800.BookingsRemoteDatasource>(
        () => _i800.BookingsRemoteDatasourceImpl(gh<_i557.ApiClient>()));
    gh.lazySingleton<_i729.HelpSupportRemoteDatasource>(
        () => _i729.HelpSupportRemoteDatasourceImpl(gh<_i557.ApiClient>()));
    gh.lazySingleton<_i344.MyTicketingRemoteDatasource>(
        () => _i344.MyTicketingRemoteDatasourceImpl(gh<_i557.ApiClient>()));
    gh.lazySingleton<_i754.PreviousBookingsRepository>(() =>
        _i27.PreviousBookingsRepositoryImpl(
            gh<_i971.PreviousBookingsRemoteDatasource>()));
    gh.lazySingleton<_i152.EmployeesRemoteDatasource>(
        () => _i152.EmployeesRemoteDatasourceImpl(gh<_i557.ApiClient>()));
    gh.lazySingleton<_i0.HomeRepository>(() => _i76.HomeRepositoryImpl(
          gh<_i278.HomeRemoteDataSource>(),
          gh<_i651.HiveService>(),
        ));
    gh.lazySingleton<_i817.BookingsRepository>(() =>
        _i124.BookingsRepositoryImpl(gh<_i800.BookingsRemoteDatasource>()));
    gh.lazySingleton<_i128.EmployeesRepository>(() =>
        _i1027.EmployeesRepositoryImpl(gh<_i152.EmployeesRemoteDatasource>()));
    gh.lazySingleton<_i444.SetOnlineCenterUseCase>(
        () => _i444.SetOnlineCenterUseCase(gh<_i0.HomeRepository>()));
    gh.lazySingleton<_i150.SetOfflineCenterUseCase>(
        () => _i150.SetOfflineCenterUseCase(gh<_i0.HomeRepository>()));
    gh.lazySingleton<_i1033.GetHomeDataUseCase>(
        () => _i1033.GetHomeDataUseCase(gh<_i0.HomeRepository>()));
    gh.lazySingleton<_i725.MyTicketingRepository>(() =>
        _i964.MyTicketingRepositoryImpl(
            gh<_i344.MyTicketingRemoteDatasource>()));
    gh.lazySingleton<_i897.QuickRequestsRepository>(() =>
        _i39.QuickRequestsRepositoryImpl(
            gh<_i136.QuickRequestsRemoteDatasource>()));
    gh.lazySingleton<_i787.AuthRepository>(() => _i153.AuthRepositoryImpl(
          gh<_i161.AuthRemoteDataSource>(),
          gh<_i142.SecureStorageService>(),
          gh<_i651.HiveService>(),
          gh<_i745.AuthSessionNotifier>(),
        ));
    gh.lazySingleton<_i314.SetEmployeeScheduleUseCase>(() =>
        _i314.SetEmployeeScheduleUseCase(gh<_i128.EmployeesRepository>()));
    gh.lazySingleton<_i957.GetEmployeeScheduleUseCase>(() =>
        _i957.GetEmployeeScheduleUseCase(gh<_i128.EmployeesRepository>()));
    gh.lazySingleton<_i197.GetEmployeeShiftsUseCase>(
        () => _i197.GetEmployeeShiftsUseCase(gh<_i128.EmployeesRepository>()));
    gh.lazySingleton<_i867.SetOnlineOfflineEmployeeUseCase>(() =>
        _i867.SetOnlineOfflineEmployeeUseCase(gh<_i128.EmployeesRepository>()));
    gh.lazySingleton<_i711.HelpSupportRepository>(() =>
        _i940.HelpSupportRepositoryImpl(
            gh<_i729.HelpSupportRemoteDatasource>()));
    gh.lazySingleton<_i539.GetOrderDetailsUseCase>(
        () => _i539.GetOrderDetailsUseCase(gh<_i817.BookingsRepository>()));
    gh.lazySingleton<_i540.UpdateOrderCheckCashierUseCase>(() =>
        _i540.UpdateOrderCheckCashierUseCase(gh<_i817.BookingsRepository>()));
    gh.lazySingleton<_i626.GetTodayOrdersUseCase>(
        () => _i626.GetTodayOrdersUseCase(gh<_i817.BookingsRepository>()));
    gh.lazySingleton<_i795.UpdateOrderStatusUseCase>(
        () => _i795.UpdateOrderStatusUseCase(gh<_i817.BookingsRepository>()));
    gh.lazySingleton<_i513.GetQuickRequestsUseCase>(() =>
        _i513.GetQuickRequestsUseCase(gh<_i897.QuickRequestsRepository>()));
    gh.lazySingleton<_i513.GetQuickRequestDetailsUseCase>(() =>
        _i513.GetQuickRequestDetailsUseCase(
            gh<_i897.QuickRequestsRepository>()));
    gh.lazySingleton<_i513.SendQuickOfferUseCase>(
        () => _i513.SendQuickOfferUseCase(gh<_i897.QuickRequestsRepository>()));
    gh.lazySingleton<_i513.GetQuickRequestSpecialistsUseCase>(() =>
        _i513.GetQuickRequestSpecialistsUseCase(
            gh<_i897.QuickRequestsRepository>()));
    gh.lazySingleton<_i513.AcceptQuickRequestUseCase>(() =>
        _i513.AcceptQuickRequestUseCase(gh<_i897.QuickRequestsRepository>()));
    gh.lazySingleton<_i513.RejectQuickRequestUseCase>(() =>
        _i513.RejectQuickRequestUseCase(gh<_i897.QuickRequestsRepository>()));
    gh.lazySingleton<_i513.WithdrawQuickOfferUseCase>(() =>
        _i513.WithdrawQuickOfferUseCase(gh<_i897.QuickRequestsRepository>()));
    gh.lazySingleton<_i513.IgnoreQuickRequestUseCase>(() =>
        _i513.IgnoreQuickRequestUseCase(gh<_i897.QuickRequestsRepository>()));
    gh.lazySingleton<_i813.GetPreviousBookingsUseCase>(() =>
        _i813.GetPreviousBookingsUseCase(
            gh<_i754.PreviousBookingsRepository>()));
    gh.lazySingleton<_i557.DeleteAccountUseCase>(
        () => _i557.DeleteAccountUseCase(gh<_i711.HelpSupportRepository>()));
    gh.lazySingleton<_i188.LoginUseCase>(
        () => _i188.LoginUseCase(gh<_i787.AuthRepository>()));
    gh.lazySingleton<_i55.SendCommentUseCase>(
        () => _i55.SendCommentUseCase(gh<_i725.MyTicketingRepository>()));
    gh.lazySingleton<_i424.GetTicketCommentsUseCase>(() =>
        _i424.GetTicketCommentsUseCase(gh<_i725.MyTicketingRepository>()));
    gh.lazySingleton<_i155.GetMyTicketingUseCase>(
        () => _i155.GetMyTicketingUseCase(gh<_i725.MyTicketingRepository>()));
    gh.lazySingleton<_i268.AddCancelTicketReasonsUseCase>(() =>
        _i268.AddCancelTicketReasonsUseCase(gh<_i725.MyTicketingRepository>()));
    gh.lazySingleton<_i793.GetMyCancelTicketReasonsUseCase>(() =>
        _i793.GetMyCancelTicketReasonsUseCase(
            gh<_i725.MyTicketingRepository>()));
    return this;
  }
}

class _$RegisterModule extends _i142.RegisterModule {}
