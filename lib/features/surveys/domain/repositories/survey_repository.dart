abstract class SurveyRepository {
  Future<List<Map<String, dynamic>>> getAllSurveys();
  Future<Map<String, dynamic>?> getSurveyById(String id);
  Future<void> saveAnswers(String surveyId, Map<String, dynamic> answers);
}
