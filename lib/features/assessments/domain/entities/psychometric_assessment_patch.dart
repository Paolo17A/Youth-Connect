import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment.dart';

part 'psychometric_assessment_patch.freezed.dart';

/// Partial psychometric document update (only non-null fields are written).
@freezed
class PsychometricAssessmentPatch with _$PsychometricAssessmentPatch {
  const factory PsychometricAssessmentPatch({
    PsychometricTestResult? toleranceTest,
    PsychometricTestResult? slaveOfSocials,
    PsychometricTestResult? twentyStatements,
    Map<String, PersonalShieldEntry>? personalShield,
    bool? hasTwentyStatementsBadge,
    bool? hasPersonalShieldBadge,
  }) = _PsychometricAssessmentPatch;
}
