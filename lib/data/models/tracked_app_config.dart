import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tracked_app_config.g.dart';

@JsonSerializable()
@HiveType(typeId: 0)
class TrackedAppConfig {
  @HiveField(0)
  final String packageName;

  @HiveField(1)
  final String appName;

  @HiveField(2)
  final bool isTracked;

  @HiveField(3)
  final String category; // 'social', 'game', 'other'

  TrackedAppConfig({
    required this.packageName,
    required this.appName,
    this.isTracked = false,
    this.category = 'other',
  });

  factory TrackedAppConfig.fromJson(Map<String, dynamic> json) => _$TrackedAppConfigFromJson(json);
  Map<String, dynamic> toJson() => _$TrackedAppConfigToJson(this);
}
