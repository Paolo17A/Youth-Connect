import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/features/assessments/data/models/personal_shield_entry_model.dart';
import 'package:ywda/features/assessments/data/models/psychometric_test_result_model.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment.dart';

part 'psychometric_assessment_model.freezed.dart';
part 'psychometric_assessment_model.g.dart';

@freezed
class PsychometricAssessmentModel with _$PsychometricAssessmentModel {
  const PsychometricAssessmentModel._();

  const factory PsychometricAssessmentModel({
    @JsonKey(name: PsychometricFields.toleranceTest)
    @Default(PsychometricTestResultModel())
    PsychometricTestResultModel toleranceTest,
    @JsonKey(name: PsychometricFields.slaveOfSocials)
    @Default(PsychometricTestResultModel())
    PsychometricTestResultModel slaveOfSocials,
    @JsonKey(name: PsychometricFields.twentyStatements)
    @Default(PsychometricTestResultModel())
    PsychometricTestResultModel twentyStatements,
    @JsonKey(name: PsychometricFields.personalShield)
    @Default({})
    Map<String, PersonalShieldEntryModel> personalShield,
    @JsonKey(name: PsychometricFields.hasTwentyStatementsBadge)
    @Default(false)
    bool hasTwentyStatementsBadge,
    @JsonKey(name: PsychometricFields.hasPersonalShieldBadge)
    @Default(false)
    bool hasPersonalShieldBadge,
  }) = _PsychometricAssessmentModel;

  factory PsychometricAssessmentModel.fromJson(Map<String, dynamic> json) =>
      _$PsychometricAssessmentModelFromJson(json);

  factory PsychometricAssessmentModel.fromEntity(
    PsychometricAssessment entity,
  ) =>
      PsychometricAssessmentModel(
        toleranceTest:
            PsychometricTestResultModel.fromEntity(entity.toleranceTest),
        slaveOfSocials:
            PsychometricTestResultModel.fromEntity(entity.slaveOfSocials),
        twentyStatements:
            PsychometricTestResultModel.fromEntity(entity.twentyStatements),
        personalShield: entity.personalShield.map(
          (key, value) =>
              MapEntry(key, PersonalShieldEntryModel.fromEntity(value)),
        ),
        hasTwentyStatementsBadge: entity.hasTwentyStatementsBadge,
        hasPersonalShieldBadge: entity.hasPersonalShieldBadge,
      );

  PsychometricAssessment toEntity() => PsychometricAssessment(
        toleranceTest: toleranceTest.toEntity(),
        slaveOfSocials: slaveOfSocials.toEntity(),
        twentyStatements: twentyStatements.toEntity(),
        personalShield: personalShield.map(
          (key, value) => MapEntry(key, value.toEntity()),
        ),
        hasTwentyStatementsBadge: hasTwentyStatementsBadge,
        hasPersonalShieldBadge: hasPersonalShieldBadge,
      );
}
