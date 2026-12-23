import '../../features/settings/features/my_ticketing/presentation/providers/ticket_ownership_provider.dart';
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
// import '../../features/bookings/features/quick_requests/features/quick_request_pricing/presentation/screens/quick_offer_screen.dart';
import '../../features/bookings/features/quick_requests/features/quick_request_details/presentation/screens/quick_request_details_screen.dart';
import '../../features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';
import '../../features/bookings/features/quick_requests/features/quick_request_pricing/presentation/screens/quick_request_pricing_screen.dart';
import '../../features/bookings/features/quick_requests/features/quick_request_result/presentation/models/quick_request_result.dart';
import '../../features/bookings/features/quick_requests/features/quick_request_result/presentation/screens/quick_request_result_screen.dart';
import '../../features/settings/features/help_support/presentation/screen/help_support_screen.dart';
import '../../features/settings/features/my_ticketing/presentation/screens/my_ticketing_screen.dart';
import '../../features/settings/features/my_ticketing/presentation/screens/ticket_reason_screen.dart';
import '../../features/settings/features/previous_bookings/presentation/screens/previous_booking_details_screen.dart';
import '../../features/settings/features/previous_bookings/presentation/screens/previous_bookings_screen.dart';
import '../../features/home/features/employees/presentation/screens/employee_screen.dart';
import '../../features/notifications/presentation/cashier_notifications_screen.dart';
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
        path: AppRoutes.notifications,
        builder: (BuildContext context, GoRouterState state) =>
            const CashierNotificationsScreen(),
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
          // From a booking: its ticket and number; from My Tickets: the id.
          return switch (state.extra) {
            final TicketConversationArgs args => TicketConversationScreen(
                ticketId: args.ticketId,
                orderId: args.orderId,
              ),
            final extra => TicketConversationScreen(ticketId: extra as int),
          };
        },
      ),
      GoRoute(
        path: AppRoutes.quickRequestDetails,
        builder: (BuildContext context, GoRouterState state) {
          final request = state.extra as QuickRequestModel;
          return QuickRequestDetailsScreen(request: request);
        },
      ),
      GoRoute(
        path: AppRoutes.quickRequestPricing,
        builder: (BuildContext context, GoRouterState state) {
          final request = state.extra as QuickRequestModel;
          return QuickRequestPricingScreen(request: request);
        },
      ),
      GoRoute(
        path: AppRoutes.quickRequestResult,
        builder: (BuildContext context, GoRouterState state) {
          final result = state.extra as QuickRequestResult;
          return QuickRequestResultScreen(result: result);
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text(
          L10n.pageNotFound,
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

    return resolveRedirect(
      location: location,
      isAuthenticated: await _authSession.hasValidSession(),
      sessionExpired: _authSession.sessionExpired,
    );
  }

  /// An expired session (the backend rejected the token) goes to the login
  /// screen to sign in again, with no message; the token and the session ids
  /// are kept until a new login or a manual log out.
  @visibleForTesting
  static String? resolveRedirect({
    required String location,
    required bool isAuthenticated,
    required bool sessionExpired,
  }) {
    final isLoginRoute = location == AppRoutes.login;

    if (!isAuthenticated && !isLoginRoute) {
      return AppRoutes.login;
    }

    if (sessionExpired && !isLoginRoute) {
      return AppRoutes.login;
    }

    if (isAuthenticated && isLoginRoute && !sessionExpired) {
      return AppRoutes.home;
    }

    return null;
  }
}
