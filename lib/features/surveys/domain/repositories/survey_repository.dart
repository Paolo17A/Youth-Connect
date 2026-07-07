import 'package:ywda/features/surveys/domain/entities/survey.dart';

abstract class SurveyRepository {
  Future<List<Survey>> getAllSurveys();
  Future<Survey?> getSurveyById(String id);
  Future<void> saveAnswers(SurveyAnswers answers);
}
