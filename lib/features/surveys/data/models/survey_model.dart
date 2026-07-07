import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/core/data/json_converters.dart';
import 'package:ywda/features/surveys/data/models/survey_question_model.dart';
import 'package:ywda/features/surveys/domain/entities/survey.dart';

part 'survey_model.freezed.dart';
part 'survey_model.g.dart';

List<SurveyQuestionModel> _questionsFromJson(List<dynamic>? json) {
  if (json == null) return [];
  return json
      .whereType<Map>()
      .map((item) => SurveyQuestionModel.fromJson(
            Map<String, dynamic>.from(item),
          ))
      .toList();
}

@freezed
class SurveyModel with _$SurveyModel {
  const SurveyModel._();

  const factory SurveyModel({
    @JsonKey(name: FirestoreMetaFields.id) required String id,
    @JsonKey(name: SurveyFields.dateAdded)
    @FirestoreDateTimeConverter()
    DateTime? dateAdded,
    @JsonKey(name: SurveyFields.questions, fromJson: _questionsFromJson)
    @Default([])
    List<SurveyQuestionModel> questions,
  }) = _SurveyModel;

  factory SurveyModel.fromJson(Map<String, dynamic> json) =>
      _$SurveyModelFromJson(json);

  factory SurveyModel.fromEntity(Survey entity) => SurveyModel(
        id: entity.id,
        dateAdded: entity.dateAdded,
        questions: entity.questions
            .map(SurveyQuestionModel.fromEntity)
            .toList(),
      );

  Survey toEntity() => Survey(
        id: id,
        dateAdded: dateAdded,
        questions: questions.map((q) => q.toEntity()).toList(),
      );
}
