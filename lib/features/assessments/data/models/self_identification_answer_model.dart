import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/core/data/json_converters.dart';
import 'package:ywda/features/assessments/domain/entities/self_identification_data.dart';

part 'self_identification_answer_model.freezed.dart';
part 'self_identification_answer_model.g.dart';

@freezed
class SelfIdentificationAnswerModel with _$SelfIdentificationAnswerModel {
  const SelfIdentificationAnswerModel._();

  const factory SelfIdentificationAnswerModel({
    @JsonKey(name: SelfIdentificationFields.answer) required String answer,
    @JsonKey(name: SelfIdentificationFields.dateAdded)
    @FirestoreDateTimeConverter()
    required DateTime dateAdded,
  }) = _SelfIdentificationAnswerModel;

  factory SelfIdentificationAnswerModel.fromJson(Map<String, dynamic> json) =>
      _$SelfIdentificationAnswerModelFromJson(json);

  factory SelfIdentificationAnswerModel.fromEntity(
    SelfIdentificationAnswer entity,
  ) =>
      SelfIdentificationAnswerModel(
        answer: entity.answer,
        dateAdded: entity.dateAdded,
      );

  SelfIdentificationAnswer toEntity() => SelfIdentificationAnswer(
        answer: answer,
        dateAdded: dateAdded,
      );
}
