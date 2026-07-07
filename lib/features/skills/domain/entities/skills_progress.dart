import 'package:freezed_annotation/freezed_annotation.dart';

part 'skills_progress.freezed.dart';

@freezed
class SubskillProgress with _$SubskillProgress {
  const factory SubskillProgress({
    String? status,
    String? grade,
    num? score,
    Map<String, dynamic>? answers,
    String? remarks,
    String? videoTitle,
    String? videoURL,
    String? essayTitle,
    String? essayContent,
  }) = _SubskillProgress;
}

/// skillName → subskillName → progress
@freezed
class SkillsProgress with _$SkillsProgress {
  const factory SkillsProgress({
    @Default({}) Map<String, Map<String, SubskillProgress>> skills,
  }) = _SkillsProgress;
}
