// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personalmood.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PersonalMoodAdapter extends TypeAdapter<PersonalMood> {
  @override
  final int typeId = 2;

  @override
  PersonalMood read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PersonalMood(
      title: fields[0] as String,
      description: fields[1] as String,
      percent: fields[2] as String,
      dateTime: fields[3] as DateTime,
      categry: fields[4] as String,
      image: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, PersonalMood obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.description)
      ..writeByte(2)
      ..write(obj.percent)
      ..writeByte(3)
      ..write(obj.dateTime)
      ..writeByte(4)
      ..write(obj.categry)
      ..writeByte(5)
      ..write(obj.image);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PersonalMoodAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
