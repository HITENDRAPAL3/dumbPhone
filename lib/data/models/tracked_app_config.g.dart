// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tracked_app_config.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TrackedAppConfigAdapter extends TypeAdapter<TrackedAppConfig> {
  @override
  final int typeId = 0;

  @override
  TrackedAppConfig read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TrackedAppConfig(
      packageName: fields[0] as String,
      appName: fields[1] as String,
      isTracked: fields[2] as bool,
      category: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TrackedAppConfig obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.packageName)
      ..writeByte(1)
      ..write(obj.appName)
      ..writeByte(2)
      ..write(obj.isTracked)
      ..writeByte(3)
      ..write(obj.category);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TrackedAppConfigAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrackedAppConfig _$TrackedAppConfigFromJson(Map<String, dynamic> json) =>
    TrackedAppConfig(
      packageName: json['packageName'] as String,
      appName: json['appName'] as String,
      isTracked: json['isTracked'] as bool? ?? false,
      category: json['category'] as String? ?? 'other',
    );

Map<String, dynamic> _$TrackedAppConfigToJson(TrackedAppConfig instance) =>
    <String, dynamic>{
      'packageName': instance.packageName,
      'appName': instance.appName,
      'isTracked': instance.isTracked,
      'category': instance.category,
    };
