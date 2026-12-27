import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:homeey_mobile/app.dart';
import 'package:homeey_mobile/core/config/env_config.dart';
import 'package:homeey_mobile/core/di/injection.dart';
import 'package:homeey_mobile/core/theme/theme_cubit.dart';
import 'package:homeey_mobile/features/services/data/datasources/services_local_datasource.dart';
import 'package:homeey_mobile/features/technician/data/datasources/technician_local_datasource.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {}

  await Hive.initFlutter();
  final prefsBox = await Hive.openBox<dynamic>(ThemeCubit.boxName);
  final tasksBox = await Hive.openBox<dynamic>(
    TechnicianLocalDataSourceImpl.tasksBoxName,
  );
  final queueBox = await Hive.openBox<dynamic>(
    TechnicianLocalDataSourceImpl.queueBoxName,
  );
  final serviceOrdersBox = await Hive.openBox<dynamic>(
    ServicesLocalDataSourceImpl.ordersBoxName,
  );

  await Supabase.initialize(
    url: EnvConfig.isSupabaseConfigured
        ? EnvConfig.supabaseUrl
        : 'https://placeholder.supabase.co',
    publishableKey: EnvConfig.isSupabaseConfigured
        ? EnvConfig.supabaseAnonKey
        : 'placeholder-anon-key',
    authOptions: const FlutterAuthClientOptions(
      localStorage: EmptyLocalStorage(),
    ),
  );

  await initDependencies(
    prefsBox: prefsBox,
    tasksBox: tasksBox,
    queueBox: queueBox,
    serviceOrdersBox: serviceOrdersBox,
  );

  runApp(const HomeeyApp());
}
