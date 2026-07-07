import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/features/skills/data/models/subskill_progress_model.dart';
import 'package:ywda/features/skills/domain/entities/skills_progress.dart';

part 'skills_progress_model.freezed.dart';

@freezed
class SkillsProgressModel with _$SkillsProgressModel {
  const SkillsProgressModel._();

  const factory SkillsProgressModel({
    @Default({}) Map<String, Map<String, SubskillProgressModel>> skills,
  }) = _SkillsProgressModel;

  factory SkillsProgressModel.fromFirestoreJson(Map<String, dynamic> json) {
    final skills = <String, Map<String, SubskillProgressModel>>{};
    for (final skillEntry in json.entries) {
      final skillValue = skillEntry.value;
      if (skillValue is! Map) continue;
      final subskills = <String, SubskillProgressModel>{};
      for (final subskillEntry in skillValue.entries) {
        final progressValue = subskillEntry.value;
        if (progressValue is Map) {
          subskills[subskillEntry.key] = SubskillProgressModel.fromJson(
            Map<String, dynamic>.from(progressValue),
          );
        }
      }
      skills[skillEntry.key] = subskills;
    }
    return SkillsProgressModel(skills: skills);
  }

  factory SkillsProgressModel.fromEntity(SkillsProgress entity) =>
      SkillsProgressModel(
        skills: entity.skills.map(
          (skillName, subskills) => MapEntry(
            skillName,
            subskills.map(
              (subskillName, progress) => MapEntry(
                subskillName,
                SubskillProgressModel.fromEntity(progress),
              ),
            ),
          ),
        ),
      );

  Map<String, dynamic> toFirestoreJson() => skills.map(
        (skillName, subskills) => MapEntry(
          skillName,
          subskills.map(
            (subskillName, progress) =>
                MapEntry(subskillName, progress.toJson()),
          ),
        ),
      );

  SkillsProgress toEntity() => SkillsProgress(
        skills: skills.map(
          (skillName, subskills) => MapEntry(
            skillName,
            subskills.map(
              (subskillName, progress) =>
                  MapEntry(subskillName, progress.toEntity()),
            ),
          ),
        ),
      );
}
