import 'package:freezed_annotation/freezed_annotation.dart';

part 'emotion_tracker.freezed.dart';

@freezed
class EmotionEntry with _$EmotionEntry {
  const factory EmotionEntry({
    required String emotion,
    required String description,
    required DateTime dateTime,
  }) = _EmotionEntry;
}

/// Flat map of entry ID → [EmotionEntry] (matches Firestore document shape).
@freezed
class EmotionTracker with _$EmotionTracker {
  const factory EmotionTracker({
    @Default({}) Map<String, EmotionEntry> entries,
  }) = _EmotionTracker;
}
