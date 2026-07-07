import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/features/surveys/domain/entities/survey.dart';
import 'package:ywda/features/surveys/domain/usecases/survey_usecase.dart';

class SurveyViewModel {
  SurveyViewModel(this._surveyUseCase);

  final SurveyUseCase _surveyUseCase;

  Future<List<Survey>> getAllSurveys() => _surveyUseCase.getAllSurveys();

  Future<void> saveAnswers({
    required String surveyId,
    required Map<String, String> answers,
  }) =>
      _surveyUseCase.saveAnswers(surveyId: surveyId, answers: answers);
}

final surveyViewModelProvider = Provider<SurveyViewModel>(
  (ref) => SurveyViewModel(getIt<SurveyUseCase>()),
);
