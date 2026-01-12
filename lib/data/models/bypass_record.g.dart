// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bypass_record.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BypassRecordAdapter extends TypeAdapter<BypassRecord> {
  @override
  final int typeId = 3;

  @override
  BypassRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BypassRecord(
      id: fields[0] as String,
      timestamp: fields[1] as DateTime,
      durationMinutes: fields[2] as int,
      method: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, BypassRecord obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.timestamp)
      ..writeByte(2)
      ..write(obj.durationMinutes)
      ..writeByte(3)
      ..write(obj.method);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BypassRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BypassRecord _$BypassRecordFromJson(Map<String, dynamic> json) => BypassRecord(
      id: json['id'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      method: json['method'] as String? ?? 'hold_button',
    );

Map<String, dynamic> _$BypassRecordToJson(BypassRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'timestamp': instance.timestamp.toIso8601String(),
      'durationMinutes': instance.durationMinutes,
      'method': instance.method,
    };
