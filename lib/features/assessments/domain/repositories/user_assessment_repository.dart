import 'package:ywda/features/assessments/domain/entities/emotion_tracker.dart';
import 'package:ywda/features/assessments/domain/entities/gender_development.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment.dart';
import 'package:ywda/features/assessments/domain/entities/psychometric_assessment_patch.dart';
import 'package:ywda/features/assessments/domain/entities/self_identification_data.dart';

abstract class UserAssessmentRepository {
  Future<GenderDevelopment> getGenderDevelopment();
  Future<void> setGenderDevelopment(GenderDevelopment data);
  Future<EmotionTracker> getEmotionTracker();
  Future<void> setEmotionTracker(EmotionTracker data);
  Future<PsychometricAssessment> getPsychometric();
  Future<void> setPsychometric(PsychometricAssessment data);
  Future<void> updatePsychometricFields(PsychometricAssessmentPatch patch);
  Future<SelfIdentificationData> getSelfIdentification();
  Future<void> setSelfIdentification(SelfIdentificationData data);
  Future<String> uploadPersonalShieldImage({
    required String parameter,
    required String filePath,
  });
}
