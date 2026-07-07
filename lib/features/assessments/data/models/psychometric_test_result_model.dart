import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment.dart';

part 'psychometric_test_result_model.freezed.dart';
part 'psychometric_test_result_model.g.dart';

List<String> _entriesFromJson(dynamic json) {
  if (json is List) return json.map((e) => '$e').toList();
  return [];
}

@freezed
class PsychometricTestResultModel with _$PsychometricTestResultModel {
  const PsychometricTestResultModel._();

  const factory PsychometricTestResultModel({
    @JsonKey(name: PsychometricTestFields.entries, fromJson: _entriesFromJson)
    @Default([])
    List<String> entries,
    @JsonKey(name: PsychometricTestFields.rating) @Default('') String rating,
  }) = _PsychometricTestResultModel;

  factory PsychometricTestResultModel.fromJson(Map<String, dynamic> json) =>
      _$PsychometricTestResultModelFromJson(json);

  factory PsychometricTestResultModel.fromEntity(
    PsychometricTestResult entity,
  ) =>
      PsychometricTestResultModel(
        entries: List<String>.from(entity.entries),
        rating: entity.rating,
      );

  PsychometricTestResult toEntity() => PsychometricTestResult(
        entries: List<String>.from(entries),
        rating: rating,
      );
}
