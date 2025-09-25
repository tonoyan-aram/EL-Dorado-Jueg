// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'congratulation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Congratulation _$CongratulationFromJson(Map<String, dynamic> json) =>
    Congratulation(
      id: json['id'] as String,
      text: json['text'] as String,
      tags: (json['tags'] as List<dynamic>)
          .map((e) => $enumDecode(_$CongratulationTagEnumMap, e))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$CongratulationToJson(Congratulation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'tags': instance.tags.map((e) => _$CongratulationTagEnumMap[e]!).toList(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$CongratulationTagEnumMap = {
  CongratulationTag.birthday: 'birthday',
  CongratulationTag.holiday: 'holiday',
  CongratulationTag.anniversary: 'anniversary',
  CongratulationTag.achievement: 'achievement',
  CongratulationTag.wedding: 'wedding',
  CongratulationTag.graduation: 'graduation',
  CongratulationTag.other: 'other',
};
