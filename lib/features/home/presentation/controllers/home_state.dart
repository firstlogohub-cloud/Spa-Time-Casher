part of 'home_controller.dart';

@freezed
abstract class HomeState with _$HomeState {
  const HomeState._();

  const factory HomeState({
    @Default(NetworkState.idle) NetworkState status,
    HomeDataModel? homeData,
    // @Default([]) List<Specialist> filteredSpecialists,
    @Default('') String searchQuery,
    @Default(false) bool centerStatus,
    String? errorMessage,
  }) = _HomeState;

  bool get isLoading => status == NetworkState.loading;
}
