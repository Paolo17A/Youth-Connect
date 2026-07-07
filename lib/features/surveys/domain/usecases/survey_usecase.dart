import 'package:ywda/features/surveys/domain/entities/survey.dart';
import 'package:ywda/features/surveys/domain/repositories/survey_repository.dart';

class SurveyUseCase {
  const SurveyUseCase(this._repository);

  final SurveyRepository _repository;

  Future<List<Survey>> getAllSurveys() => _repository.getAllSurveys();

  Future<Survey?> getSurveyById(String id) => _repository.getSurveyById(id);

  Future<void> saveAnswers({
    required String surveyId,
    required Map<String, String> answers,
  }) =>
      _repository.saveAnswers(
        SurveyAnswers(answers: {surveyId: answers}),
      );
}
