import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/bypass_settings.dart';
import '../../data/models/bypass_record.dart';

class BypassState {
  final BypassSettings settings;
  final bool isBypassActive;
  final DateTime? bypassEndTime;
  final int usedBypassesToday;

  BypassState({
    required this.settings,
    this.isBypassActive = false,
    this.bypassEndTime,
    this.usedBypassesToday = 0,
  });

  BypassState copyWith({
    BypassSettings? settings,
    bool? isBypassActive,
    DateTime? bypassEndTime,
    int? usedBypassesToday,
  }) {
    return BypassState(
      settings: settings ?? this.settings,
      isBypassActive: isBypassActive ?? this.isBypassActive,
      bypassEndTime: bypassEndTime ?? this.bypassEndTime,
      usedBypassesToday: usedBypassesToday ?? this.usedBypassesToday,
    );
  }
}

class BypassController extends StateNotifier<BypassState> {
  final Box<BypassSettings> _settingsBox;
  final Box<BypassRecord> _recordsBox;

  BypassController(this._settingsBox, this._recordsBox)
      : super(BypassState(settings: BypassSettings())) {
    _init();
  }

  void _init() {
    final settings = _settingsBox.get('config') ?? BypassSettings();
    
    // Calculate used bypasses today
    final today = DateTime.now();
    final usedToday = _recordsBox.values.where((r) =>
        r.timestamp.year == today.year &&
        r.timestamp.month == today.month &&
        r.timestamp.day == today.day).length;

    state = state.copyWith(settings: settings, usedBypassesToday: usedToday);
  }

  bool canBypass() {
    return state.usedBypassesToday < state.settings.maxBypassesPerDay;
  }

  Future<void> activateBypass() async {
    if (!canBypass()) return;

    final duration = state.settings.bypassDurationMinutes;
    final endTime = DateTime.now().add(Duration(minutes: duration));

    // Record the event
    final record = BypassRecord(
      id: DateTime.now().toIso8601String(),
      timestamp: DateTime.now(),
      durationMinutes: duration,
      method: state.settings.requirePin ? 'pin' : 'friction',
    );
    await _recordsBox.add(record);

    state = state.copyWith(
      isBypassActive: true,
      bypassEndTime: endTime,
      usedBypassesToday: state.usedBypassesToday + 1,
    );

    // Auto-disable after duration
    Future.delayed(Duration(minutes: duration), () {
      if (state.isBypassActive) {
        state = state.copyWith(isBypassActive: false, bypassEndTime: null);
      }
    });
  }

  void cancelBypass() {
    state = state.copyWith(isBypassActive: false, bypassEndTime: null);
  }
}

final bypassControllerProvider = StateNotifierProvider<BypassController, BypassState>((ref) {
   throw UnimplementedError('Initialize in main.dart');
});
