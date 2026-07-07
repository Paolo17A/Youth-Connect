import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/features/surveys/domain/usecases/survey_usecase.dart';

class SurveyViewModel {
  SurveyViewModel(this._surveyUseCase);

  final SurveyUseCase _surveyUseCase;

  Future<List<Map<String, dynamic>>> getAllSurveys() =>
      _surveyUseCase.getAllSurveys();

  Future<void> saveAnswers(String surveyId, Map<String, dynamic> answers) =>
      _surveyUseCase.saveAnswers(surveyId, answers);
}

final surveyViewModelProvider = Provider<SurveyViewModel>(
  (ref) => SurveyViewModel(getIt<SurveyUseCase>()),
);
