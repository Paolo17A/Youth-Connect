import 'package:freezed_annotation/freezed_annotation.dart';

part 'survey.freezed.dart';

@freezed
class SurveyQuestion with _$SurveyQuestion {
  const factory SurveyQuestion({
    required String question,
    required String questionType,
  }) = _SurveyQuestion;
}

@freezed
class Survey with _$Survey {
  const factory Survey({
    required String id,
    DateTime? dateAdded,
    @Default([]) List<SurveyQuestion> questions,
  }) = _Survey;
}

/// surveyId → questionIndex → answer
@freezed
class SurveyAnswers with _$SurveyAnswers {
  const factory SurveyAnswers({
    @Default({}) Map<String, Map<String, String>> answers,
  }) = _SurveyAnswers;
}
