import 'package:json_annotation/json_annotation.dart';

part 'congratulation.g.dart';

enum CongratulationTag {
  @JsonValue('birthday')
  birthday,
  @JsonValue('holiday')
  holiday,
  @JsonValue('anniversary')
  anniversary,
  @JsonValue('achievement')
  achievement,
  @JsonValue('wedding')
  wedding,
  @JsonValue('graduation')
  graduation,
  @JsonValue('other')
  other;

  String get displayName {
    switch (this) {
      case CongratulationTag.birthday:
        return 'Birthday';
      case CongratulationTag.holiday:
        return 'Holiday';
      case CongratulationTag.anniversary:
        return 'Anniversary';
      case CongratulationTag.achievement:
        return 'Achievement';
      case CongratulationTag.wedding:
        return 'Wedding';
      case CongratulationTag.graduation:
        return 'Graduation';
      case CongratulationTag.other:
        return 'Other';
    }
  }
}

@JsonSerializable()
class Congratulation {
  final String id;
  final String text;
  final List<CongratulationTag> tags;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Congratulation({
    required this.id,
    required this.text,
    required this.tags,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Congratulation.fromJson(Map<String, dynamic> json) =>
      _$CongratulationFromJson(json);

  Map<String, dynamic> toJson() => _$CongratulationToJson(this);

  Congratulation copyWith({
    String? id,
    String? text,
    List<CongratulationTag>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Congratulation(
      id: id ?? this.id,
      text: text ?? this.text,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

}
