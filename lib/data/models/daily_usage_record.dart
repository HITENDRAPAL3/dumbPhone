import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'daily_usage_record.g.dart';

@JsonSerializable()
@HiveType(typeId: 1)
class DailyUsageRecord {
  @HiveField(0)
  final DateTime date;

  @HiveField(1)
  final int totalUsageSeconds;

  @HiveField(2)
  final int trackedUsageSeconds;

  @HiveField(3)
  final Map<String, int> appUsageSeconds;

  @HiveField(4)
  final bool isDumbModeTriggered;

  DailyUsageRecord({
    required this.date,
    this.totalUsageSeconds = 0,
    this.trackedUsageSeconds = 0,
    this.appUsageSeconds = const {},
    this.isDumbModeTriggered = false,
  });

  factory DailyUsageRecord.fromJson(Map<String, dynamic> json) => _$DailyUsageRecordFromJson(json);
  Map<String, dynamic> toJson() => _$DailyUsageRecordToJson(this);

  DailyUsageRecord copyWith({
    DateTime? date,
    int? totalUsageSeconds,
    int? trackedUsageSeconds,
    Map<String, int>? appUsageSeconds,
    bool? isDumbModeTriggered,
  }) {
    return DailyUsageRecord(
      date: date ?? this.date,
      totalUsageSeconds: totalUsageSeconds ?? this.totalUsageSeconds,
      trackedUsageSeconds: trackedUsageSeconds ?? this.trackedUsageSeconds,
      appUsageSeconds: appUsageSeconds ?? this.appUsageSeconds,
      isDumbModeTriggered: isDumbModeTriggered ?? this.isDumbModeTriggered,
    );
  }
}
