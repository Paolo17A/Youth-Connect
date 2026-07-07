import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/features/surveys/domain/entities/survey.dart';

part 'survey_answers_model.freezed.dart';

@freezed
class SurveyAnswersModel with _$SurveyAnswersModel {
  const SurveyAnswersModel._();

  const factory SurveyAnswersModel({
    @Default({}) Map<String, Map<String, String>> answers,
  }) = _SurveyAnswersModel;

  factory SurveyAnswersModel.fromFirestoreJson(Map<String, dynamic> json) {
    final answers = <String, Map<String, String>>{};
    for (final surveyEntry in json.entries) {
      final surveyValue = surveyEntry.value;
      if (surveyValue is! Map) continue;
      answers[surveyEntry.key] = surveyValue.map(
        (key, value) => MapEntry('$key', '$value'),
      );
    }
    return SurveyAnswersModel(answers: answers);
  }

  factory SurveyAnswersModel.fromEntity(SurveyAnswers entity) =>
      SurveyAnswersModel(
        answers: entity.answers.map(
          (surveyId, questionAnswers) => MapEntry(
            surveyId,
            Map<String, String>.from(questionAnswers),
          ),
        ),
      );

  Map<String, dynamic> toFirestoreJson() => answers.map(
        (surveyId, questionAnswers) => MapEntry(
          surveyId,
          Map<String, dynamic>.from(questionAnswers),
        ),
      );

  SurveyAnswers toEntity() => SurveyAnswers(
        answers: answers.map(
          (surveyId, questionAnswers) => MapEntry(
            surveyId,
            Map<String, String>.from(questionAnswers),
          ),
        ),
      );
}
