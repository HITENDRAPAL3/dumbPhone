// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bypass_settings.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BypassSettingsAdapter extends TypeAdapter<BypassSettings> {
  @override
  final int typeId = 2;

  @override
  BypassSettings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BypassSettings(
      maxBypassesPerDay: fields[0] as int,
      bypassDurationMinutes: fields[1] as int,
      cooldownSeconds: fields[2] as int,
      requirePin: fields[3] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, BypassSettings obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.maxBypassesPerDay)
      ..writeByte(1)
      ..write(obj.bypassDurationMinutes)
      ..writeByte(2)
      ..write(obj.cooldownSeconds)
      ..writeByte(3)
      ..write(obj.requirePin);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BypassSettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BypassSettings _$BypassSettingsFromJson(Map<String, dynamic> json) =>
    BypassSettings(
      maxBypassesPerDay: (json['maxBypassesPerDay'] as num?)?.toInt() ?? 3,
      bypassDurationMinutes:
          (json['bypassDurationMinutes'] as num?)?.toInt() ?? 15,
      cooldownSeconds: (json['cooldownSeconds'] as num?)?.toInt() ?? 10,
      requirePin: json['requirePin'] as bool? ?? false,
    );

Map<String, dynamic> _$BypassSettingsToJson(BypassSettings instance) =>
    <String, dynamic>{
      'maxBypassesPerDay': instance.maxBypassesPerDay,
      'bypassDurationMinutes': instance.bypassDurationMinutes,
      'cooldownSeconds': instance.cooldownSeconds,
      'requirePin': instance.requirePin,
    };
