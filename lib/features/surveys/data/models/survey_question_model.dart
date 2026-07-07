import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/features/surveys/domain/entities/survey.dart';

part 'survey_question_model.freezed.dart';
part 'survey_question_model.g.dart';

@freezed
class SurveyQuestionModel with _$SurveyQuestionModel {
  const SurveyQuestionModel._();

  const factory SurveyQuestionModel({
    @JsonKey(name: SurveyQuestionFields.question) required String question,
    @JsonKey(name: SurveyQuestionFields.questionType)
    required String questionType,
  }) = _SurveyQuestionModel;

  factory SurveyQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$SurveyQuestionModelFromJson(json);

  factory SurveyQuestionModel.fromEntity(SurveyQuestion entity) =>
      SurveyQuestionModel(
        question: entity.question,
        questionType: entity.questionType,
      );

  SurveyQuestion toEntity() => SurveyQuestion(
        question: question,
        questionType: questionType,
      );
}
