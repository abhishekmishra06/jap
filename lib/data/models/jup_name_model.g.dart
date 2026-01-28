// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jup_name_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class JupNameModelAdapter extends TypeAdapter<JupNameModel> {
  @override
  final int typeId = 0;

  @override
  JupNameModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return JupNameModel(
      id: fields[0] as String,
      name: fields[1] as String,
      emoji: fields[2] as String,
      voiceType: fields[3] as String,
      musicVibe: fields[4] as String,
      hasReminder: fields[5] as bool,
      reminderTime: fields[6] as String?,
      createdAt: fields[7] as DateTime,
      updatedAt: fields[8] as DateTime,
      notificationId: fields[9] as int?,
      counter: fields[10] as int,
      targetCount: fields[11] as int?,
      selectedSong: fields[12] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, JupNameModel obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.emoji)
      ..writeByte(3)
      ..write(obj.voiceType)
      ..writeByte(4)
      ..write(obj.musicVibe)
      ..writeByte(5)
      ..write(obj.hasReminder)
      ..writeByte(6)
      ..write(obj.reminderTime)
      ..writeByte(7)
      ..write(obj.createdAt)
      ..writeByte(8)
      ..write(obj.updatedAt)
      ..writeByte(9)
      ..write(obj.notificationId)
      ..writeByte(10)
      ..write(obj.counter)
      ..writeByte(11)
      ..write(obj.targetCount)
      ..writeByte(12)
      ..write(obj.selectedSong);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is JupNameModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
