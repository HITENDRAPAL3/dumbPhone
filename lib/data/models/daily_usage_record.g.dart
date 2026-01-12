// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_usage_record.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DailyUsageRecordAdapter extends TypeAdapter<DailyUsageRecord> {
  @override
  final int typeId = 1;

  @override
  DailyUsageRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DailyUsageRecord(
      date: fields[0] as DateTime,
      totalUsageSeconds: fields[1] as int,
      trackedUsageSeconds: fields[2] as int,
      appUsageSeconds: (fields[3] as Map).cast<String, int>(),
      isDumbModeTriggered: fields[4] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, DailyUsageRecord obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.date)
      ..writeByte(1)
      ..write(obj.totalUsageSeconds)
      ..writeByte(2)
      ..write(obj.trackedUsageSeconds)
      ..writeByte(3)
      ..write(obj.appUsageSeconds)
      ..writeByte(4)
      ..write(obj.isDumbModeTriggered);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DailyUsageRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyUsageRecord _$DailyUsageRecordFromJson(Map<String, dynamic> json) =>
    DailyUsageRecord(
      date: DateTime.parse(json['date'] as String),
      totalUsageSeconds: (json['totalUsageSeconds'] as num?)?.toInt() ?? 0,
      trackedUsageSeconds: (json['trackedUsageSeconds'] as num?)?.toInt() ?? 0,
      appUsageSeconds: (json['appUsageSeconds'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const {},
      isDumbModeTriggered: json['isDumbModeTriggered'] as bool? ?? false,
    );

Map<String, dynamic> _$DailyUsageRecordToJson(DailyUsageRecord instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'totalUsageSeconds': instance.totalUsageSeconds,
      'trackedUsageSeconds': instance.trackedUsageSeconds,
      'appUsageSeconds': instance.appUsageSeconds,
      'isDumbModeTriggered': instance.isDumbModeTriggered,
    };
