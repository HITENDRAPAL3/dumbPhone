import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'bypass_settings.g.dart';

@JsonSerializable()
@HiveType(typeId: 2)
class BypassSettings {
  @HiveField(0)
  final int maxBypassesPerDay;

  @HiveField(1)
  final int bypassDurationMinutes;

  @HiveField(2)
  final int cooldownSeconds; // "Friction" time (e.g., hold button for 10s)

  @HiveField(3)
  final bool requirePin;

  BypassSettings({
    this.maxBypassesPerDay = 3,
    this.bypassDurationMinutes = 15,
    this.cooldownSeconds = 10,
    this.requirePin = false,
  });

  factory BypassSettings.fromJson(Map<String, dynamic> json) => _$BypassSettingsFromJson(json);
  Map<String, dynamic> toJson() => _$BypassSettingsToJson(this);
}
