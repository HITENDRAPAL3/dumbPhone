import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'router.dart';
import 'presentation/providers/theme_provider.dart';
import 'data/models/tracked_app_config.dart';
import 'data/models/daily_usage_record.dart';
import 'data/models/bypass_settings.dart';
import 'data/models/bypass_record.dart';
import 'presentation/controllers/phone_mode_controller.dart';
import 'presentation/controllers/bypass_controller.dart';
import 'core/providers/usage_providers.dart';
import 'data/datasources/monitoring_service_native_source.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await Hive.initFlutter();
  
  // Register Adapters
  Hive.registerAdapter(TrackedAppConfigAdapter());
  Hive.registerAdapter(DailyUsageRecordAdapter());
  Hive.registerAdapter(BypassSettingsAdapter());
  Hive.registerAdapter(BypassRecordAdapter());

  // Open Boxes
  final trackedAppsBox = await Hive.openBox<TrackedAppConfig>('tracked_apps');
  final usageBox = await Hive.openBox<DailyUsageRecord>('daily_usage');
  final bypassSettingsBox = await Hive.openBox<BypassSettings>('bypass_settings');
  final bypassRecordsBox = await Hive.openBox<BypassRecord>('bypass_records');
  await Hive.openBox('settings');

  final prefs = await SharedPreferences.getInstance();
  final monitoringService = MonitoringServiceNativeSource();

  runApp(ProviderScope(
    overrides: [
      phoneModeControllerProvider.overrideWith((ref) {
        final usageRepo = ref.watch(usageRepositoryProvider);
        final themeController = ref.watch(themeControllerProvider.notifier);
        return PhoneModeController(usageRepo, usageBox, trackedAppsBox, themeController, prefs, monitoringService);
      }),
      bypassControllerProvider.overrideWith((ref) {
        return BypassController(bypassSettingsBox, bypassRecordsBox);
      }),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeControllerProvider);

    return MaterialApp.router(
      title: 'Dumb Phone App',
      theme: theme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
