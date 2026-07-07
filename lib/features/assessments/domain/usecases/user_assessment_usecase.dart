import 'package:ywda/features/assessments/domain/entities/emotion_tracker.dart';
import 'package:ywda/features/assessments/domain/entities/gender_development.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment_patch.dart';
import 'package:ywda/features/assessments/domain/entities/self_identification_data.dart';
import 'package:ywda/features/assessments/domain/repositories/user_assessment_repository.dart';

class UserAssessmentUseCase {
  const UserAssessmentUseCase(this._repository);

  final UserAssessmentRepository _repository;

  Future<GenderDevelopment> getGenderDevelopment() =>
      _repository.getGenderDevelopment();

  Future<void> setGenderDevelopment(GenderDevelopment data) =>
      _repository.setGenderDevelopment(data);

  Future<EmotionTracker> getEmotionTracker() => _repository.getEmotionTracker();

  Future<void> setEmotionTracker(EmotionTracker data) =>
      _repository.setEmotionTracker(data);

  Future<PsychometricAssessment> getPsychometric() =>
      _repository.getPsychometric();

  Future<void> setPsychometric(PsychometricAssessment data) =>
      _repository.setPsychometric(data);

  Future<void> updatePsychometricFields(PsychometricAssessmentPatch patch) =>
      _repository.updatePsychometricFields(patch);

  Future<SelfIdentificationData> getSelfIdentification() =>
      _repository.getSelfIdentification();

  Future<void> setSelfIdentification(SelfIdentificationData data) =>
      _repository.setSelfIdentification(data);

  Future<String> uploadPersonalShieldImage({
    required String parameter,
    required String filePath,
  }) =>
      _repository.uploadPersonalShieldImage(
        parameter: parameter,
        filePath: filePath,
      );
}
