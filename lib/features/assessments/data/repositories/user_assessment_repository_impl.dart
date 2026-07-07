import 'package:ywda/core/data/cloud_storage_service.dart';
import 'package:ywda/core/session/current_session.dart';
import 'package:ywda/features/account/data/services/user_service.dart';
import 'package:ywda/features/assessments/data/models/emotion_tracker_model.dart';
import 'package:ywda/features/assessments/data/models/gender_development_model.dart';
import 'package:ywda/features/assessments/data/models/psychometric_assessment_model.dart';
import 'package:ywda/features/assessments/data/models/self_identification_data_model.dart';
import 'package:ywda/features/assessments/domain/entities/emotion_tracker.dart';
import 'package:ywda/features/assessments/domain/entities/gender_development.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment.dart';
import 'package:ywda/features/assessments/data/models/psychometric_assessment_patch_model.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment_patch.dart';
import 'package:ywda/features/assessments/domain/entities/self_identification_data.dart';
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
  Future<GenderDevelopment> getGenderDevelopment() async {
    final data = await _userService.getGenderDevelopment(_uid);
    return GenderDevelopmentModel.fromJson(data).toEntity();
  }

  @override
  Future<void> setGenderDevelopment(GenderDevelopment data) async {
    await _userService.setGenderDevelopment(
      _uid,
      GenderDevelopmentModel.fromEntity(data).toFirestoreJson(),
    );
  }

  @override
  Future<EmotionTracker> getEmotionTracker() async {
    final data = await _userService.getEmotionTracker(_uid);
    return EmotionTrackerModel.fromFirestoreJson(data).toEntity();
  }

  @override
  Future<void> setEmotionTracker(EmotionTracker data) async {
    await _userService.setEmotionTracker(
      _uid,
      EmotionTrackerModel.fromEntity(data).toFirestoreJson(),
    );
  }

  @override
  Future<PsychometricAssessment> getPsychometric() async {
    final data = await _userService.getPsychometric(_uid);
    return PsychometricAssessmentModel.fromJson(data).toEntity();
  }

  @override
  Future<void> setPsychometric(PsychometricAssessment data) async {
    await _userService.setPsychometric(
      _uid,
      PsychometricAssessmentModel.fromEntity(data).toJson(),
    );
  }

  @override
  Future<void> updatePsychometricFields(PsychometricAssessmentPatch patch) async {
    final currentJson = await _userService.getPsychometric(_uid);
    final patchJson =
        PsychometricAssessmentPatchModel.fromEntity(patch).toPatchJson();
    await _userService.setPsychometric(_uid, {...currentJson, ...patchJson});
  }

  @override
  Future<SelfIdentificationData> getSelfIdentification() async {
    final data = await _userService.getSelfIdentification(_uid);
    return SelfIdentificationDataModel.fromFirestoreJson(data).toEntity();
  }

  @override
  Future<void> setSelfIdentification(SelfIdentificationData data) async {
    await _userService.setSelfIdentification(
      _uid,
      SelfIdentificationDataModel.fromEntity(data).toFirestoreJson(),
    );
  }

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
