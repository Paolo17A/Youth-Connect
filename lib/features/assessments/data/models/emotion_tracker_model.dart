import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/features/assessments/data/models/emotion_entry_model.dart';
import 'package:ywda/features/assessments/domain/entities/emotion_tracker.dart';

part 'emotion_tracker_model.freezed.dart';

@freezed
class EmotionTrackerModel with _$EmotionTrackerModel {
  const EmotionTrackerModel._();

  const factory EmotionTrackerModel({
    @Default({}) Map<String, EmotionEntryModel> entries,
  }) = _EmotionTrackerModel;

  factory EmotionTrackerModel.fromFirestoreJson(Map<String, dynamic> json) {
    final parsed = <String, EmotionEntryModel>{};
    for (final entry in json.entries) {
      final value = entry.value;
      if (value is Map) {
        parsed[entry.key] = EmotionEntryModel.fromJson(
          Map<String, dynamic>.from(value),
        );
      }
    }
    return EmotionTrackerModel(entries: parsed);
  }

  factory EmotionTrackerModel.fromEntity(EmotionTracker entity) =>
      EmotionTrackerModel(
        entries: entity.entries.map(
          (key, value) =>
              MapEntry(key, EmotionEntryModel.fromEntity(value)),
        ),
      );

  Map<String, dynamic> toFirestoreJson() => entries.map(
        (key, value) => MapEntry(key, value.toJson()),
      );

  EmotionTracker toEntity() => EmotionTracker(
        entries: entries.map(
          (key, value) => MapEntry(key, value.toEntity()),
        ),
      );
}
