import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/auth/presentation/pages/complete_resident_profile_page.dart';
import 'package:homeey_mobile/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:homeey_mobile/features/auth/presentation/pages/login_page.dart';
import 'package:homeey_mobile/features/auth/presentation/pages/reset_password_page.dart';
import 'package:homeey_mobile/features/auth/presentation/pages/splash_page.dart';
import 'package:homeey_mobile/features/resident/presentation/pages/create_ticket_wizard_page.dart';
import 'package:homeey_mobile/features/resident/presentation/pages/maintenance_schedule_page.dart';
import 'package:homeey_mobile/features/resident/presentation/pages/resident_detail_page.dart';
import 'package:homeey_mobile/features/resident/presentation/pages/resident_shell_page.dart';
import 'package:homeey_mobile/features/resident/presentation/pages/ticket_detail_page.dart';
import 'package:homeey_mobile/features/resident/presentation/pages/warranty_page.dart';
import 'package:homeey_mobile/features/safety/presentation/pages/observation_page.dart';
import 'package:homeey_mobile/features/safety/presentation/pages/safety_report_detail_page.dart';
import 'package:homeey_mobile/features/safety/presentation/pages/security_pos_page.dart';
import 'package:homeey_mobile/features/safety/presentation/pages/sos_countdown_page.dart';
import 'package:homeey_mobile/features/safety/presentation/pages/sos_page.dart';
import 'package:homeey_mobile/features/services/presentation/pages/estate_service_order_page.dart';
import 'package:homeey_mobile/features/technician/presentation/pages/technician_task_detail_page.dart';
import 'package:homeey_mobile/features/technician/presentation/pages/technician_tasks_page.dart';

class _RouterRefreshStream extends ChangeNotifier {
  _RouterRefreshStream(Stream<dynamic> stream) {
    _sub = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _sub;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}

class AppRouter {
  AppRouter(this._authBloc);

  final AuthBloc _authBloc;
  final ValueNotifier<bool> _splashDone = ValueNotifier<bool>(false);
  late final _RouterRefreshStream _authRefresh = _RouterRefreshStream(
    _authBloc.stream,
  );

  void _finishSplash() {
    if (!_splashDone.value) {
      _splashDone.value = true;
    }
  }

  String _homeRouteForRole(String role) => switch (role) {
    'penghuni' => '/resident',
    'teknisi' => '/technician',
    'keamanan' => '/security',
    _ => '/login',
  };

  static const Set<String> _publicAuthRoutes = {
    '/login',
    '/forgot-password',
    '/reset-password',
  };

  late final GoRouter router = GoRouter(
    initialLocation: '/splash',
    refreshListenable: Listenable.merge([_authRefresh, _splashDone]),
    redirect: (context, state) {
      final authState = _authBloc.state;
      final profile = authState.profile;
      final loc = state.matchedLocation;

      if (authState.isPasswordRecovery) {
        return loc == '/reset-password' ? null : '/reset-password';
      }

      if (!_splashDone.value) {
        return loc == '/splash' ? null : '/splash';
      }

      if (profile == null) {
        return _publicAuthRoutes.contains(loc) ? null : '/login';
      }

      if (profile.needsResidentOnboarding) {
        return loc == '/resident/complete-profile'
            ? null
            : '/resident/complete-profile';
      }

      final allowedPrefix = _homeRouteForRole(profile.role);
      if (loc == '/splash' ||
          _publicAuthRoutes.contains(loc) ||
          loc == '/resident/complete-profile') {
        return allowedPrefix;
      }
      if (!loc.startsWith(allowedPrefix)) {
        return allowedPrefix;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (_, _) => SplashPage(onFinished: _finishSplash),
      ),
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) => CustomTransitionPage<void>(
          key: state.pageKey,
          transitionDuration: const Duration(milliseconds: 280),
          child: const LoginPage(),
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (_, _) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/reset-password',
        builder: (_, _) => const ResetPasswordPage(),
      ),
      // Penghuni
      GoRoute(
        path: '/resident',
        builder: (_, _) =>
            ResidentShellPage(key: ValueKey(_authBloc.state.profile?.id)),
      ),
      GoRoute(
        path: '/resident/complete-profile',
        builder: (_, _) => const CompleteResidentProfilePage(),
      ),
      GoRoute(
        path: '/resident/profile-detail',
        builder: (_, _) => const ResidentDetailPage(),
      ),
      GoRoute(
        path: '/resident/create-ticket',
        builder: (_, state) => CreateTicketWizardPage(
          initialCategory: state.uri.queryParameters['category'],
        ),
      ),
      GoRoute(
        path: '/resident/ticket/:id',
        builder: (_, state) =>
            TicketDetailPage(ticketId: state.pathParameters['id'] ?? ''),
      ),
      GoRoute(
        path: '/resident/warranty',
        builder: (_, _) => const WarrantyPage(),
      ),
      GoRoute(
        path: '/resident/schedule',
        builder: (_, _) => const MaintenanceSchedulePage(),
      ),
      GoRoute(
        path: '/resident/service/:code',
        builder: (_, state) => EstateServiceOrderPage(
          serviceCode: state.pathParameters['code'] ?? 'galon_gas',
        ),
      ),
      GoRoute(path: '/resident/sos', builder: (_, _) => const SosPage()),
      GoRoute(
        path: '/resident/sos-countdown',
        builder: (_, state) {
          final extra =
              state.extra as Map<String, String>? ?? const <String, String>{};
          return SosCountdownPage(
            reportType: extra['type'] ?? 'Lainnya',
            note: extra['note'] ?? '',
          );
        },
      ),
      GoRoute(
        path: '/resident/observation',
        builder: (_, _) => const ObservationPage(),
      ),
      GoRoute(
        path: '/resident/safety/:id',
        builder: (_, state) =>
            SafetyReportDetailPage(reportId: state.pathParameters['id'] ?? ''),
      ),
      // Teknisi
      GoRoute(
        path: '/technician',
        builder: (_, _) =>
            TechnicianTasksPage(key: ValueKey(_authBloc.state.profile?.id)),
      ),
      GoRoute(
        path: '/technician/task/:id',
        builder: (_, state) => TechnicianTaskDetailPage(
          ticketId: state.pathParameters['id'] ?? '',
        ),
      ),
      // Keamanan
      GoRoute(
        path: '/security',
        builder: (_, _) =>
            SecurityPosPage(key: ValueKey(_authBloc.state.profile?.id)),
      ),
    ],
  );
}
