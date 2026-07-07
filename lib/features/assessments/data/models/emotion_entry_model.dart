import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/core/data/json_converters.dart';
import 'package:ywda/features/assessments/domain/entities/emotion_tracker.dart';

part 'emotion_entry_model.freezed.dart';
part 'emotion_entry_model.g.dart';

@freezed
class EmotionEntryModel with _$EmotionEntryModel {
  const EmotionEntryModel._();

  const factory EmotionEntryModel({
    @JsonKey(name: EmotionTrackerFields.emotion) required String emotion,
    @JsonKey(name: EmotionTrackerFields.description) required String description,
    @JsonKey(name: EmotionTrackerFields.dateTime)
    @FirestoreDateTimeConverter()
    required DateTime dateTime,
  }) = _EmotionEntryModel;

  factory EmotionEntryModel.fromJson(Map<String, dynamic> json) =>
      _$EmotionEntryModelFromJson(json);

  factory EmotionEntryModel.fromEntity(EmotionEntry entity) =>
      EmotionEntryModel(
        emotion: entity.emotion,
        description: entity.description,
        dateTime: entity.dateTime,
      );

  EmotionEntry toEntity() => EmotionEntry(
        emotion: emotion,
        description: description,
        dateTime: dateTime,
      );
}
