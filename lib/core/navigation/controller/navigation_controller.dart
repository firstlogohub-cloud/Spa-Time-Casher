import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'navigation_controller.g.dart';
part 'navigation_state.dart';
part 'navigation_controller.freezed.dart';

@riverpod
class NavigationController extends _$NavigationController {
  @override
  NavigationState build() => const NavigationState();

  void changeTab(NavigationTab tab) {
    state = state.copyWith(activeTab: tab);
  }
}