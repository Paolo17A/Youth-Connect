import 'package:ywda/core/session/current_session.dart';
import 'package:ywda/features/account/data/services/user_service.dart';
import 'package:ywda/features/surveys/data/models/survey_answers_model.dart';
import 'package:ywda/features/surveys/data/models/survey_model.dart';
import 'package:ywda/features/surveys/data/services/survey_service.dart';
import 'package:ywda/features/surveys/domain/entities/survey.dart';
import 'package:ywda/features/surveys/domain/repositories/survey_repository.dart';

class SurveyRepositoryImpl implements SurveyRepository {
  SurveyRepositoryImpl(this._surveyService, this._userService, this._session);

  final SurveyService _surveyService;
  final UserService _userService;
  final CurrentSession _session;

  String get _uid => _session.requireUserId();

  @override
  Future<List<Survey>> getAllSurveys() async {
    final surveys = await _surveyService.getAllSurveys();
    return surveys.map((s) => SurveyModel.fromJson(s).toEntity()).toList();
  }

  @override
  Future<Survey?> getSurveyById(String id) async {
    final survey = await _surveyService.getSurveyById(id);
    if (survey == null) return null;
    return SurveyModel.fromJson(survey).toEntity();
  }

  @override
  Future<void> saveAnswers(SurveyAnswers answers) async {
    final current = await _userService.getSurveyAnswers(_uid);
    final currentModel = SurveyAnswersModel.fromFirestoreJson(current);
    final merged = SurveyAnswersModel(
      answers: {
        ...currentModel.answers,
        ...answers.answers,
      },
    );
    await _userService.setSurveyAnswers(_uid, merged.toFirestoreJson());
  }
}
