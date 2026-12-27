import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeey_mobile/core/di/injection.dart';
import 'package:homeey_mobile/core/router/app_router.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/theme/theme_cubit.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_dashboard_cubit.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_tickets_bloc.dart';
import 'package:homeey_mobile/features/safety/presentation/bloc/safety_bloc.dart';
import 'package:homeey_mobile/features/safety/presentation/bloc/security_bloc.dart';
import 'package:homeey_mobile/features/services/presentation/bloc/services_cubit.dart';
import 'package:homeey_mobile/features/technician/presentation/bloc/technician_bloc.dart';

class HomeeyApp extends StatefulWidget {
  const HomeeyApp({super.key});

  @override
  State<HomeeyApp> createState() => _HomeeyAppState();
}

class _HomeeyAppState extends State<HomeeyApp> {
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _appRouter = AppRouter(sl<AuthBloc>());
    sl<AuthBloc>().add(const AuthEvent.checkSession());
  }

  void _resetAllSessionBlocs() {
    sl<ResidentDashboardCubit>().reset();
    sl<ResidentTicketsBloc>().add(const ResidentTicketsEvent.reset());
    sl<SafetyBloc>().add(const SafetyEvent.reset());
    sl<SecurityBloc>().add(const SecurityEvent.reset());
    sl<ServicesCubit>().reset();
    sl<TechnicianBloc>().add(const TechnicianEvent.reset());
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>.value(value: sl<ThemeCubit>()),
        BlocProvider<AuthBloc>.value(value: sl<AuthBloc>()),
        BlocProvider<ResidentDashboardCubit>.value(
          value: sl<ResidentDashboardCubit>(),
        ),
        BlocProvider<ResidentTicketsBloc>.value(
          value: sl<ResidentTicketsBloc>(),
        ),
        BlocProvider<TechnicianBloc>.value(value: sl<TechnicianBloc>()),
        BlocProvider<SafetyBloc>.value(value: sl<SafetyBloc>()),
        BlocProvider<SecurityBloc>.value(value: sl<SecurityBloc>()),
        BlocProvider<ServicesCubit>.value(value: sl<ServicesCubit>()),
      ],
      child: BlocListener<AuthBloc, AuthState>(
        listenWhen: (prev, curr) => prev.profile?.id != curr.profile?.id,
        listener: (_, _) => _resetAllSessionBlocs(),
        child: BlocBuilder<ThemeCubit, HomeeyThemeMode>(
          builder: (context, themeMode) {
            return MaterialApp.router(
              title: 'Homeey',
              debugShowCheckedModeBanner: false,
              theme: HomeeyTheme.build(themeMode),
              routerConfig: _appRouter.router,
            );
          },
        ),
      ),
    );
  }
}
