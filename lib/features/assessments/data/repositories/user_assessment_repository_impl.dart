import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/core/data/cloud_storage_service.dart';
import 'package:ywda/core/session/current_session.dart';
import 'package:ywda/features/account/data/services/user_service.dart';
import 'package:ywda/features/assessments/domain/repositories/user_assessment_repository.dart';

class UserAssessmentRepositoryImpl implements UserAssessmentRepository {
  UserAssessmentRepositoryImpl(
    this._userService,
    this._storageService,
    this._session,
  );

  final UserService _userService;
  final CloudStorageService _storageService;
  final CurrentSession _session;

  String get _uid => _session.requireUserId();

  @override
  Future<Map<String, dynamic>?> getAssessmentDoc(String docName) async {
    switch (docName) {
      case UserAssessmentDocs.genderDevelopment:
        return getGenderDevelopment();
      case UserAssessmentDocs.emotionTracker:
        return getEmotionTracker();
      case UserAssessmentDocs.psychometric:
        return getPsychometric();
      case UserAssessmentDocs.selfIdentification:
        return getSelfIdentification();
      default:
        return null;
    }
  }

  @override
  Future<void> saveAssessmentDoc(
    String docName,
    Map<String, dynamic> data,
  ) async {
    switch (docName) {
      case UserAssessmentDocs.genderDevelopment:
        await setGenderDevelopment(data);
      case UserAssessmentDocs.emotionTracker:
        await setEmotionTracker(data);
      case UserAssessmentDocs.psychometric:
        await setPsychometric(data);
      case UserAssessmentDocs.selfIdentification:
        await setSelfIdentification(data);
    }
  }

  @override
  Future<Map<String, dynamic>> getGenderDevelopment() =>
      _userService.getGenderDevelopment(_uid);

  @override
  Future<void> setGenderDevelopment(Map<String, dynamic> data) =>
      _userService.setGenderDevelopment(_uid, data);

  @override
  Future<Map<String, dynamic>> getEmotionTracker() =>
      _userService.getEmotionTracker(_uid);

  @override
  Future<void> setEmotionTracker(Map<String, dynamic> data) =>
      _userService.setEmotionTracker(_uid, data);

  @override
  Future<Map<String, dynamic>> getPsychometric() =>
      _userService.getPsychometric(_uid);

  @override
  Future<void> setPsychometric(Map<String, dynamic> data) =>
      _userService.setPsychometric(_uid, data);

  @override
  Future<void> updatePsychometricFields(Map<String, dynamic> fields) =>
      _userService.updatePsychometricFields(_uid, fields);

  @override
  Future<Map<String, dynamic>> getSelfIdentification() =>
      _userService.getSelfIdentification(_uid);

  @override
  Future<void> setSelfIdentification(Map<String, dynamic> data) =>
      _userService.setSelfIdentification(_uid, data);

  @override
  Future<String> uploadPersonalShieldImage({
    required String parameter,
    required String filePath,
  }) =>
      _storageService.uploadPersonalShieldImage(
        uid: _uid,
        parameter: parameter,
        filePath: filePath,
      );
}
