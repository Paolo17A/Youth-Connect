import 'package:ywda/core/session/current_session.dart';
import 'package:ywda/features/account/data/services/user_service.dart';
import 'package:ywda/features/surveys/data/services/survey_service.dart';
import 'package:ywda/features/surveys/domain/repositories/survey_repository.dart';

class SurveyRepositoryImpl implements SurveyRepository {
  SurveyRepositoryImpl(this._surveyService, this._userService, this._session);

  final SurveyService _surveyService;
  final UserService _userService;
  final CurrentSession _session;

  String get _uid => _session.requireUserId();

  @override
  Future<List<Map<String, dynamic>>> getAllSurveys() =>
      _surveyService.getAllSurveys();

  @override
  Future<Map<String, dynamic>?> getSurveyById(String id) =>
      _surveyService.getSurveyById(id);

  @override
  Future<void> saveAnswers(
    String surveyId,
    Map<String, dynamic> answers,
  ) async {
    final current = await _userService.getSurveyAnswers(_uid);
    final updated = Map<String, dynamic>.from(current);
    updated[surveyId] = answers;
    await _userService.setSurveyAnswers(_uid, updated);
  }
}
