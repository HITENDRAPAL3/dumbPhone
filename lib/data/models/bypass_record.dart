import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'bypass_record.g.dart';

@JsonSerializable()
@HiveType(typeId: 3)
class BypassRecord {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime timestamp;

  @HiveField(2)
  final int durationMinutes;

  @HiveField(3)
  final String method; // 'hold_button', 'pin', etc.

  BypassRecord({
    required this.id,
    required this.timestamp,
    required this.durationMinutes,
    this.method = 'hold_button',
  });

  factory BypassRecord.fromJson(Map<String, dynamic> json) => _$BypassRecordFromJson(json);
  Map<String, dynamic> toJson() => _$BypassRecordToJson(this);
}
