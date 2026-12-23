import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bookings_tab_controller.g.dart';

enum BookingsTab { today, quickRequests }

@riverpod
class BookingsTabController extends _$BookingsTabController {
  @override
  BookingsTab build() => BookingsTab.today;

  void select(BookingsTab tab) => state = tab;
}