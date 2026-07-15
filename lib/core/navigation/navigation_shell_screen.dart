import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/bookings/presentation/screens/bookings_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/settings/features/my_ticketing/presentation/screens/ticket_conversation_screen.dart';
import '../../features/settings/features/my_ticketing/presentation/screens/ticket_reason_reasons_screen.dart';
import '../../features/settings/features/my_ticketing/presentation/screens/ticket_reason_screen.dart';
import '../../features/settings/screen/settings_screen.dart';
import 'bottom_navigation.dart';
import 'controller/navigation_controller.dart';


class NavigationShellScreen extends ConsumerWidget {
  const NavigationShellScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navigationState = ref.watch(navigationControllerProvider);

    return Scaffold(
      body: IndexedStack(
        index: navigationState.activeTab.index,
        children: const [
          HomeScreen(),
         // TicketReasonReasonsScreen(),
        //  TicketReasonScreen(),
        //
        //  TicketConversationScreen(),
          BookingsScreen(),
          SettingsScreen(),
        ],
      ),
      bottomNavigationBar: const AppBottomNavigationBar(),
    );
  }
}
