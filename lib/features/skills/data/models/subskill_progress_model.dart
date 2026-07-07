import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/core/data/json_converters.dart';
import 'package:ywda/features/skills/domain/entities/skills_progress.dart';

part 'subskill_progress_model.freezed.dart';
part 'subskill_progress_model.g.dart';

@freezed
class SubskillProgressModel with _$SubskillProgressModel {
  const SubskillProgressModel._();

  const factory SubskillProgressModel({
    @JsonKey(name: SkillsProgressFields.status) String? status,
    @JsonKey(name: SkillsProgressFields.grade) String? grade,
    @JsonKey(name: SkillsProgressFields.score) @NumConverter() num? score,
    @JsonKey(name: SkillsProgressFields.answers) Map<String, dynamic>? answers,
    @JsonKey(name: SkillsProgressFields.remarks) String? remarks,
    @JsonKey(name: SkillsProgressFields.videoTitle) String? videoTitle,
    @JsonKey(name: SkillsProgressFields.videoURL) String? videoURL,
    @JsonKey(name: SkillsProgressFields.essayTitle) String? essayTitle,
    @JsonKey(name: SkillsProgressFields.essayContent) String? essayContent,
  }) = _SubskillProgressModel;

  factory SubskillProgressModel.fromJson(Map<String, dynamic> json) =>
      _$SubskillProgressModelFromJson(json);

  factory SubskillProgressModel.fromEntity(SubskillProgress entity) =>
      SubskillProgressModel(
        status: entity.status,
        grade: entity.grade,
        score: entity.score,
        answers: entity.answers,
        remarks: entity.remarks,
        videoTitle: entity.videoTitle,
        videoURL: entity.videoURL,
        essayTitle: entity.essayTitle,
        essayContent: entity.essayContent,
      );

  SubskillProgress toEntity() => SubskillProgress(
        status: status,
        grade: grade,
        score: score,
        answers: answers,
        remarks: remarks,
        videoTitle: videoTitle,
        videoURL: videoURL,
        essayTitle: essayTitle,
        essayContent: essayContent,
      );
}
