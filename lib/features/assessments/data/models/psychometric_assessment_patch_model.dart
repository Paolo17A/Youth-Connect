import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/features/assessments/data/models/personal_shield_entry_model.dart';
import 'package:ywda/features/assessments/data/models/psychometric_test_result_model.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment_patch.dart';

part 'psychometric_assessment_patch_model.freezed.dart';

@freezed
class PsychometricAssessmentPatchModel with _$PsychometricAssessmentPatchModel {
  const PsychometricAssessmentPatchModel._();

  const factory PsychometricAssessmentPatchModel({
    PsychometricTestResultModel? toleranceTest,
    PsychometricTestResultModel? slaveOfSocials,
    PsychometricTestResultModel? twentyStatements,
    Map<String, PersonalShieldEntryModel>? personalShield,
    bool? hasTwentyStatementsBadge,
    bool? hasPersonalShieldBadge,
  }) = _PsychometricAssessmentPatchModel;

  factory PsychometricAssessmentPatchModel.fromEntity(
    PsychometricAssessmentPatch entity,
  ) =>
      PsychometricAssessmentPatchModel(
        toleranceTest: entity.toleranceTest == null
            ? null
            : PsychometricTestResultModel.fromEntity(entity.toleranceTest!),
        slaveOfSocials: entity.slaveOfSocials == null
            ? null
            : PsychometricTestResultModel.fromEntity(entity.slaveOfSocials!),
        twentyStatements: entity.twentyStatements == null
            ? null
            : PsychometricTestResultModel.fromEntity(entity.twentyStatements!),
        personalShield: entity.personalShield?.map(
          (key, value) =>
              MapEntry(key, PersonalShieldEntryModel.fromEntity(value)),
        ),
        hasTwentyStatementsBadge: entity.hasTwentyStatementsBadge,
        hasPersonalShieldBadge: entity.hasPersonalShieldBadge,
      );

  Map<String, dynamic> toPatchJson() {
    final json = <String, dynamic>{};
    if (toleranceTest != null) {
      json[PsychometricFields.toleranceTest] = toleranceTest!.toJson();
    }
    if (slaveOfSocials != null) {
      json[PsychometricFields.slaveOfSocials] = slaveOfSocials!.toJson();
    }
    if (twentyStatements != null) {
      json[PsychometricFields.twentyStatements] = twentyStatements!.toJson();
    }
    if (personalShield != null) {
      json[PsychometricFields.personalShield] = personalShield!.map(
        (key, value) => MapEntry(key, value.toJson()),
      );
    }
    if (hasTwentyStatementsBadge != null) {
      json[PsychometricFields.hasTwentyStatementsBadge] =
          hasTwentyStatementsBadge;
    }
    if (hasPersonalShieldBadge != null) {
      json[PsychometricFields.hasPersonalShieldBadge] = hasPersonalShieldBadge;
    }
    return json;
  }
}
