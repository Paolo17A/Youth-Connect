import 'package:freezed_annotation/freezed_annotation.dart';

part 'psychometric_assessment.freezed.dart';

@freezed
class PsychometricTestResult with _$PsychometricTestResult {
  const factory PsychometricTestResult({
    @Default([]) List<String> entries,
    @Default('') String rating,
  }) = _PsychometricTestResult;
}

@freezed
class PersonalShieldEntry with _$PersonalShieldEntry {
  const factory PersonalShieldEntry({
    @Default('') String imageURL,
  }) = _PersonalShieldEntry;
}

@freezed
class PsychometricAssessment with _$PsychometricAssessment {
  const factory PsychometricAssessment({
    @Default(PsychometricTestResult()) PsychometricTestResult toleranceTest,
    @Default(PsychometricTestResult()) PsychometricTestResult slaveOfSocials,
    @Default(PsychometricTestResult()) PsychometricTestResult twentyStatements,
    @Default({}) Map<String, PersonalShieldEntry> personalShield,
    @Default(false) bool hasTwentyStatementsBadge,
    @Default(false) bool hasPersonalShieldBadge,
  }) = _PsychometricAssessment;
}
