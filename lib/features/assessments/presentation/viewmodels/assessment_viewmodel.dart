import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/features/assessments/domain/entities/emotion_tracker.dart';
import 'package:ywda/features/assessments/domain/entities/gender_development.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment_patch.dart';
import 'package:ywda/features/assessments/domain/entities/self_identification_data.dart';
import 'package:ywda/features/assessments/domain/usecases/user_assessment_usecase.dart';

class AssessmentViewModel {
  AssessmentViewModel(this._assessmentUseCase);

  final UserAssessmentUseCase _assessmentUseCase;

  Future<GenderDevelopment> getGenderDevelopment() =>
      _assessmentUseCase.getGenderDevelopment();

  Future<void> setGenderDevelopment(GenderDevelopment data) =>
      _assessmentUseCase.setGenderDevelopment(data);

  Future<EmotionTracker> getEmotionTracker() =>
      _assessmentUseCase.getEmotionTracker();

  Future<void> setEmotionTracker(EmotionTracker data) =>
      _assessmentUseCase.setEmotionTracker(data);

  Future<PsychometricAssessment> getPsychometric() =>
      _assessmentUseCase.getPsychometric();

  Future<void> setPsychometric(PsychometricAssessment data) =>
      _assessmentUseCase.setPsychometric(data);

  Future<void> updatePsychometricFields(PsychometricAssessmentPatch patch) =>
      _assessmentUseCase.updatePsychometricFields(patch);

  Future<SelfIdentificationData> getSelfIdentification() =>
      _assessmentUseCase.getSelfIdentification();

  Future<void> setSelfIdentification(SelfIdentificationData data) =>
      _assessmentUseCase.setSelfIdentification(data);

  Future<String> uploadPersonalShieldImage({
    required String parameter,
    required String filePath,
  }) =>
      _assessmentUseCase.uploadPersonalShieldImage(
        parameter: parameter,
        filePath: filePath,
      );
}

final assessmentViewModelProvider = Provider<AssessmentViewModel>(
  (ref) => AssessmentViewModel(getIt<UserAssessmentUseCase>()),
);
