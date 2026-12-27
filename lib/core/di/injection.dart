import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:homeey_mobile/core/network/whatsapp_api_client.dart';
import 'package:homeey_mobile/core/services/connectivity_service.dart';
import 'package:homeey_mobile/core/services/local_notification_service.dart';
import 'package:homeey_mobile/core/theme/theme_cubit.dart';
import 'package:homeey_mobile/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:homeey_mobile/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:homeey_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:homeey_mobile/features/auth/domain/usecases/auth_usecases.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/resident/data/datasources/resident_remote_datasource.dart';
import 'package:homeey_mobile/features/resident/data/repositories/resident_repository_impl.dart';
import 'package:homeey_mobile/features/resident/domain/repositories/resident_repository.dart';
import 'package:homeey_mobile/features/resident/domain/usecases/resident_usecases.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/create_ticket_cubit.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_dashboard_cubit.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_tickets_bloc.dart';
import 'package:homeey_mobile/features/safety/data/datasources/safety_remote_datasource.dart';
import 'package:homeey_mobile/features/safety/data/repositories/safety_repository_impl.dart';
import 'package:homeey_mobile/features/safety/domain/repositories/safety_repository.dart';
import 'package:homeey_mobile/features/safety/domain/usecases/safety_usecases.dart';
import 'package:homeey_mobile/features/safety/presentation/bloc/safety_bloc.dart';
import 'package:homeey_mobile/features/safety/presentation/bloc/security_bloc.dart';
import 'package:homeey_mobile/features/services/data/datasources/services_local_datasource.dart';
import 'package:homeey_mobile/features/services/data/repositories/services_repository_impl.dart';
import 'package:homeey_mobile/features/services/domain/repositories/services_repository.dart';
import 'package:homeey_mobile/features/services/domain/usecases/services_usecases.dart';
import 'package:homeey_mobile/features/services/presentation/bloc/services_cubit.dart';
import 'package:homeey_mobile/features/technician/data/datasources/technician_local_datasource.dart';
import 'package:homeey_mobile/features/technician/data/datasources/technician_remote_datasource.dart';
import 'package:homeey_mobile/features/technician/data/repositories/technician_repository_impl.dart';
import 'package:homeey_mobile/features/technician/domain/repositories/technician_repository.dart';
import 'package:homeey_mobile/features/technician/domain/usecases/technician_usecases.dart';
import 'package:homeey_mobile/features/technician/presentation/bloc/technician_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final sl = GetIt.instance;

Future<void> initDependencies({
  required Box<dynamic> prefsBox,
  required Box<dynamic> tasksBox,
  required Box<dynamic> queueBox,
  required Box<dynamic> serviceOrdersBox,
}) async {
  if (sl.isRegistered<Dio>()) return;

  // Core
  sl.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 3),
        sendTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
      ),
    ),
  );
  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);
  sl.registerLazySingleton<WhatsappApiClient>(
    () => WhatsappApiClient(sl(), sl()),
  );
  sl.registerLazySingleton<ConnectivityService>(() => ConnectivityService());
  sl.registerLazySingleton<LocalNotificationService>(
    () => LocalNotificationService(),
  );
  sl.registerLazySingleton<ThemeCubit>(() => ThemeCubit(prefsBox));

  // Auth
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl(), prefsBox),
  );
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton(() => WatchAuthChangesUsecase(sl()));
  sl.registerLazySingleton(() => GetCurrentProfileUsecase(sl()));
  sl.registerLazySingleton(() => LoginUsecase(sl()));
  sl.registerLazySingleton(() => SendPasswordResetEmailUsecase(sl()));
  sl.registerLazySingleton(() => UpdatePasswordUsecase(sl()));
  sl.registerLazySingleton(() => LogoutUsecase(sl()));
  sl.registerLazySingleton(() => UpdatePrivacyConsentsUsecase(sl()));
  sl.registerLazySingleton(() => UpdateWhatsappPhoneUsecase(sl()));
  sl.registerLazySingleton(() => UpdateResidentProfileUsecase(sl()));
  sl.registerLazySingleton(() => HandoverHouseUsecase(sl()));
  sl.registerLazySingleton(() => GetUnitOccupantHistoryUsecase(sl()));
  sl.registerLazySingleton<AuthBloc>(
    () => AuthBloc(
      watchAuthChangesUsecase: sl(),
      getCurrentProfileUsecase: sl(),
      loginUsecase: sl(),
      sendPasswordResetEmailUsecase: sl(),
      updatePasswordUsecase: sl(),
      logoutUsecase: sl(),
      updatePrivacyConsentsUsecase: sl(),
      updateWhatsappPhoneUsecase: sl(),
      updateResidentProfileUsecase: sl(),
      handoverHouseUsecase: sl(),
      getUnitOccupantHistoryUsecase: sl(),
    ),
  );

  // Resident
  sl.registerLazySingleton<ResidentRemoteDataSource>(
    () => ResidentRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<ResidentRepository>(
    () => ResidentRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetResidentDashboardUsecase(sl()));
  sl.registerLazySingleton(() => GetResidentTicketsUsecase(sl()));
  sl.registerLazySingleton(() => CreateTicketUsecase(sl()));
  sl.registerLazySingleton(() => ConfirmTicketUsecase(sl()));
  sl.registerLazySingleton(() => ReopenTicketUsecase(sl()));
  sl.registerLazySingleton(() => ToggleMaintenanceChecklistUsecase(sl()));
  sl.registerLazySingleton<ResidentDashboardCubit>(
    () => ResidentDashboardCubit(
      getDashboardUsecase: sl(),
      toggleChecklistUsecase: sl(),
    ),
  );
  sl.registerLazySingleton<ResidentTicketsBloc>(
    () => ResidentTicketsBloc(
      getTicketsUsecase: sl(),
      confirmTicketUsecase: sl(),
      reopenTicketUsecase: sl(),
    ),
  );
  sl.registerFactory<CreateTicketCubit>(() => CreateTicketCubit(sl()));

  // Technician (Offline-First Hive)
  sl.registerLazySingleton<TechnicianLocalDataSource>(
    () => TechnicianLocalDataSourceImpl(
      prefsBox: prefsBox,
      tasksBox: tasksBox,
      queueBox: queueBox,
    ),
  );
  sl.registerLazySingleton<TechnicianRemoteDataSource>(
    () => TechnicianRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<TechnicianRepository>(
    () => TechnicianRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      connectivityService: sl(),
    ),
  );
  sl.registerLazySingleton(() => GetTechnicianTasksUsecase(sl()));
  sl.registerLazySingleton(() => ToggleTechnicianOfflineModeUsecase(sl()));
  sl.registerLazySingleton(() => SaveTaskPhotoUsecase(sl()));
  sl.registerLazySingleton(() => UpdateTaskChecklistUsecase(sl()));
  sl.registerLazySingleton(() => AddTaskMaterialUsecase(sl()));
  sl.registerLazySingleton(() => StartTaskUsecase(sl()));
  sl.registerLazySingleton(() => FinishTaskUsecase(sl()));
  sl.registerLazySingleton<TechnicianBloc>(
    () => TechnicianBloc(
      getTasksUsecase: sl(),
      offlineModeUsecase: sl(),
      savePhotoUsecase: sl(),
      updateChecklistUsecase: sl(),
      addMaterialUsecase: sl(),
      startTaskUsecase: sl(),
      finishTaskUsecase: sl(),
      connectivityService: sl(),
    ),
  );

  // Safety & Security
  sl.registerLazySingleton<SafetyRemoteDataSource>(
    () => SafetyRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<SafetyRepository>(() => SafetyRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetMySafetyReportsUsecase(sl()));
  sl.registerLazySingleton(() => GetSecurityReportsUsecase(sl()));
  sl.registerLazySingleton(() => SendSosUsecase(sl()));
  sl.registerLazySingleton(() => SendObservationUsecase(sl()));
  sl.registerLazySingleton(() => AdvanceSafetyReportUsecase(sl()));
  sl.registerLazySingleton(() => WatchSecurityEventsUsecase(sl()));
  sl.registerLazySingleton<SafetyBloc>(
    () => SafetyBloc(
      getMyReportsUsecase: sl(),
      sendSosUsecase: sl(),
      sendObservationUsecase: sl(),
    ),
  );
  sl.registerLazySingleton<SecurityBloc>(
    () => SecurityBloc(
      getReportsUsecase: sl(),
      advanceReportUsecase: sl(),
      watchEventsUsecase: sl(),
      notificationService: sl(),
    ),
  );

  // Estate Services (Pesan Galon, Laundry, Bersih Rumah, Servis AC, dll.)
  sl.registerLazySingleton<ServicesLocalDataSource>(
    () => ServicesLocalDataSourceImpl(serviceOrdersBox),
  );
  sl.registerLazySingleton<ServicesRepository>(
    () => ServicesRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetServiceOrdersUsecase(sl()));
  sl.registerLazySingleton(() => CreateServiceOrderUsecase(sl()));
  sl.registerLazySingleton(() => UpdateServiceOrderStatusUsecase(sl()));
  sl.registerLazySingleton<ServicesCubit>(
    () => ServicesCubit(
      getOrdersUsecase: sl(),
      createOrderUsecase: sl(),
      updateStatusUsecase: sl(),
    ),
  );
}
