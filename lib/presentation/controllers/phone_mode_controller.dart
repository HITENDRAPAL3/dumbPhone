import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/repositories/usage_repository.dart';
import '../../presentation/providers/theme_provider.dart';
import '../../data/models/daily_usage_record.dart';
import '../../data/models/tracked_app_config.dart';
import '../../data/datasources/monitoring_service_native_source.dart';

// State for the controller
class PhoneModeState {
  final DailyUsageRecord todayRecord;
  final bool isDumbModeActive;
  final Map<String, int> currentUsage; // Real-time usage from Android

  PhoneModeState({
    required this.todayRecord,
    required this.isDumbModeActive,
    this.currentUsage = const {},
  });

  PhoneModeState copyWith({
    DailyUsageRecord? todayRecord,
    bool? isDumbModeActive,
    Map<String, int>? currentUsage,
  }) {
    return PhoneModeState(
      todayRecord: todayRecord ?? this.todayRecord,
      isDumbModeActive: isDumbModeActive ?? this.isDumbModeActive,
      currentUsage: currentUsage ?? this.currentUsage,
    );
  }
}

class PhoneModeController extends StateNotifier<PhoneModeState> {
  final UsageRepository _usageRepository;
  final Box<DailyUsageRecord> _usageBox;
  final Box<TrackedAppConfig> _trackedAppsBox;
  final ThemeController _themeController;
  final SharedPreferences _sharedPrefs;
  final MonitoringServiceNativeSource _monitoringService;

  PhoneModeController(
    this._usageRepository,
    this._usageBox,
    this._trackedAppsBox,
    this._themeController,
    this._sharedPrefs,
    this._monitoringService,
  ) : super(PhoneModeState(
          todayRecord: DailyUsageRecord(date: DateTime.now()),
          isDumbModeActive: false,
        )) {
    _init();
  }

  Future<void> _init() async {
    await _loadTodayRecord();
    checkUsage();
  }

  Future<void> _loadTodayRecord() async {
    final today = DateTime.now();
    final key = "${today.year}-${today.month}-${today.day}";
    final record = _usageBox.get(key) ?? DailyUsageRecord(date: today);
    
    // Check if we should be in dumb mode based on persisted state
    if (record.isDumbModeTriggered) {
      _themeController.setDumbMode();
      _syncToNative(true);
    } else {
      _syncToNative(false);
    }

    state = state.copyWith(
      todayRecord: record,
      isDumbModeActive: record.isDumbModeTriggered,
    );
  }

  Future<void> _syncToNative(bool isDumbMode) async {
    // Sync Dumb Mode State
    await _sharedPrefs.setBool('isDumbModeActive', isDumbMode);

    // Sync Tracked Apps List for blocking
    final trackedPackages = _trackedAppsBox.values
        .where((e) => e.isTracked)
        .map((e) => e.packageName)
        .join(",");
        
    await _sharedPrefs.setString('trackedApps', trackedPackages);
  }

  Future<void> checkUsage() async {
    final hasPermission = await _usageRepository.hasPermission();
    if (!hasPermission) return;

    final fullUsage = await _usageRepository.getDailyUsage();
    
    // Filter usage based on tracked apps
    int trackedSeconds = 0;
    
    if (_trackedAppsBox.isEmpty) {
      _seedDefaultTrackedApps();
    }

    final trackedApps = _trackedAppsBox.values.where((e) => e.isTracked).map((e) => e.packageName).toSet();
    
    for (var entry in fullUsage.entries) {
      if (trackedApps.contains(entry.key)) {
        trackedSeconds += entry.value ~/ 1000; // Convert ms to seconds
      }
    }

    // Update state
    final today = DateTime.now();
    final key = "${today.year}-${today.month}-${today.day}";

    // Check threshold (e.g., 2 hours = 7200 seconds)
    // In MVP, let's use a very short threshold for testing: 5 minutes = 300 seconds
    const thresholdSeconds = 300; 

    bool triggerDumbMode = state.isDumbModeActive;
    if (trackedSeconds >= thresholdSeconds && !state.isDumbModeActive) {
      triggerDumbMode = true;
      _themeController.setDumbMode();
      await _monitoringService.startMonitoringService();
    }
    
    // Sync to native whenever we check, to ensure latest list is there
    _syncToNative(triggerDumbMode);

    final newRecord = state.todayRecord.copyWith(
      totalUsageSeconds: fullUsage.values.fold<int>(0, (sum, val) => sum + (val ~/ 1000)),
      trackedUsageSeconds: trackedSeconds,
      appUsageSeconds: fullUsage.map((k, v) => MapEntry(k, v ~/ 1000)),
      isDumbModeTriggered: triggerDumbMode,
    );

    await _usageBox.put(key, newRecord);

    state = state.copyWith(
      todayRecord: newRecord,
      currentUsage: fullUsage.map((k, v) => MapEntry(k, v ~/ 1000)),
      isDumbModeActive: triggerDumbMode,
    );
  }

  void _seedDefaultTrackedApps() {
    // Seed some common social apps
    final defaults = [
      TrackedAppConfig(packageName: 'com.instagram.android', appName: 'Instagram', isTracked: true, category: 'social'),
      TrackedAppConfig(packageName: 'com.zhiliaoapp.musically', appName: 'TikTok', isTracked: true, category: 'social'),
      TrackedAppConfig(packageName: 'com.facebook.katana', appName: 'Facebook', isTracked: true, category: 'social'),
       TrackedAppConfig(packageName: 'com.google.android.youtube', appName: 'YouTube', isTracked: true, category: 'social'),
    ];
    
    for (var app in defaults) {
      _trackedAppsBox.put(app.packageName, app);
    }
  }
}

final phoneModeControllerProvider = StateNotifierProvider<PhoneModeController, PhoneModeState>((ref) {
  throw UnimplementedError('Initialize in main.dart with override');
});
