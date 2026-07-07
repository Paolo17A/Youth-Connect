import 'package:ywda/features/surveys/domain/repositories/survey_repository.dart';

class SurveyUseCase {
  const SurveyUseCase(this._repository);

  final SurveyRepository _repository;

  Future<List<Map<String, dynamic>>> getAllSurveys() =>
      _repository.getAllSurveys();

  Future<Map<String, dynamic>?> getSurveyById(String id) =>
      _repository.getSurveyById(id);

  Future<void> saveAnswers(String surveyId, Map<String, dynamic> answers) =>
      _repository.saveAnswers(surveyId, answers);
}
