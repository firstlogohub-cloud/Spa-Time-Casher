
part of 'navigation_controller.dart';


@freezed
class NavigationState with _$NavigationState {
  const factory NavigationState({
    @Default(NavigationTab.home) NavigationTab activeTab,
  }) = _NavigationState;
}
enum NavigationTab { home, bookings, settings }
