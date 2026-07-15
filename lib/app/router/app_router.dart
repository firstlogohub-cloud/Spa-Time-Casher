import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spatime_cashier/features/bookings/features/booking_cancel/presentation/screens/booking_cancel_screen.dart';
import 'package:spatime_cashier/features/bookings/features/booking_confirm/presentation/screens/booking_Confirm_screen.dart';
import 'package:spatime_cashier/features/home/data/models/home_data_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/screens/ticket_conversation_screen.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/screens/ticket_reason_reasons_screen.dart';

import '../../core/auth/auth_session_notifier.dart';
import '../../core/di/di.dart';
import '../../core/localization/l10n.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/bookings/data/models/book_details_response_model/booking_details_response_model.dart';
import '../../features/bookings/features/booking_confirm/presentation/screens/booking_Complete_screen.dart';
import '../../features/bookings/features/booking_details/presentation/screens/booking_details_screen.dart';
import '../../features/settings/features/help_support/presentation/screen/help_support_screen.dart';
import '../../features/settings/features/my_ticketing/presentation/screens/my_ticketing_screen.dart';
import '../../features/settings/features/my_ticketing/presentation/screens/ticket_reason_screen.dart';
import '../../features/settings/features/previous_bookings/presentation/screens/previous_booking_details_screen.dart';
import '../../features/settings/features/previous_bookings/presentation/screens/previous_bookings_screen.dart';
import '../../features/home/features/employees/presentation/screens/employee_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../core/navigation/navigation_shell_screen.dart';
import 'app_routes.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';

class AppRouter {
  static final AuthSessionNotifier _authSession = getIt<AuthSessionNotifier>();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: _authSession,
    redirect: _redirect,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (BuildContext context, GoRouterState state) =>
            const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (BuildContext context, GoRouterState state) =>
            const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (BuildContext context, GoRouterState state) =>
            const NavigationShellScreen(),
      ),
      GoRoute(
        path: AppRoutes.employeeSchedule,
        builder: (BuildContext context, GoRouterState state) =>
            EmployeeScreen(employeeData: state.extra as EmployeeData),
      ),
      GoRoute(
        path: AppRoutes.bookingDetails,
        builder: (BuildContext context, GoRouterState state) {
          final orderId = state.extra as int;
          return BookingDetailsScreen(orderId: orderId);
        },
      ),
      GoRoute(
        path: AppRoutes.bookingConfirm,
        builder: (BuildContext context, GoRouterState state) {
          final orderId = state.extra as int;
          return BookingConfirmScreen(orderId: orderId);
        },
      ),
      GoRoute(
        path: AppRoutes.previousBookings,
        builder: (BuildContext context, GoRouterState state) {
          return const PreviousBookingsScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.bookingCancel,
        builder: (BuildContext context, GoRouterState state) {
          final orderId = state.extra as int;
          return BookingCancelScreen(orderId: orderId);
        },
      ),
      GoRoute(
        path: AppRoutes.previousBookingDetails,
        builder: (BuildContext context, GoRouterState state) {
          final orderId = state.extra as int;
          return PreviousBookingDetailsScreen(orderId: orderId);
        },
      ),
      GoRoute(
        path: AppRoutes.helpSupport,
        builder: (BuildContext context, GoRouterState state) {
          return const HelpSupportScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.myTicket,
        builder: (BuildContext context, GoRouterState state) {
            return const  MyTicketingScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.ticketReason,
        builder: (BuildContext context, GoRouterState state) {
            return const  TicketReasonScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.ticketReasonReasons,
        builder: (BuildContext context, GoRouterState state) {
          return const  TicketReasonReasonsScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.bookingComplete,
        builder: (BuildContext context, GoRouterState state) {
          final orderId = state.extra as int;
          return BookingCompleteScreen(orderId: orderId);
        },
      ),
      GoRoute(
        path: AppRoutes.ticketConversation,
        builder: (BuildContext context, GoRouterState state) {
          final ticketId = state.extra as int;
              return   TicketConversationScreen(ticketId: ticketId);
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text(
          L10n.pageNotFoundWithPath(state.uri.toString()),
          style: TextStyle(fontSize: FontManager.f16),
        ),
      ),
    ),
  );

  static Future<String?> _redirect(
      BuildContext context, GoRouterState state) async {
    final location = state.matchedLocation;

    if (location == AppRoutes.splash) {
      return null;
    }

    final isAuthenticated = await _authSession.hasValidSession();
    final isLoginRoute = location == AppRoutes.login;

    if (!isAuthenticated && !isLoginRoute) {
      return AppRoutes.login;
    }

    if (isAuthenticated && isLoginRoute) {
      return AppRoutes.home;
    }

    return null;
  }
}
