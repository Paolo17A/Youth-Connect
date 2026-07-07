import 'package:ywda/features/assessments/domain/repositories/user_assessment_repository.dart';

class UserAssessmentUseCase {
  const UserAssessmentUseCase(this._repository);

  final UserAssessmentRepository _repository;

  Future<Map<String, dynamic>?> getAssessmentDoc(String docName) =>
      _repository.getAssessmentDoc(docName);

  Future<void> saveAssessmentDoc(String docName, Map<String, dynamic> data) =>
      _repository.saveAssessmentDoc(docName, data);

  Future<Map<String, dynamic>> getGenderDevelopment() =>
      _repository.getGenderDevelopment();

  Future<void> setGenderDevelopment(Map<String, dynamic> data) =>
      _repository.setGenderDevelopment(data);

  Future<Map<String, dynamic>> getEmotionTracker() =>
      _repository.getEmotionTracker();

  Future<void> setEmotionTracker(Map<String, dynamic> data) =>
      _repository.setEmotionTracker(data);

  Future<Map<String, dynamic>> getPsychometric() =>
      _repository.getPsychometric();

  Future<void> setPsychometric(Map<String, dynamic> data) =>
      _repository.setPsychometric(data);

  Future<void> updatePsychometricFields(Map<String, dynamic> fields) =>
      _repository.updatePsychometricFields(fields);

  Future<Map<String, dynamic>> getSelfIdentification() =>
      _repository.getSelfIdentification();

  Future<void> setSelfIdentification(Map<String, dynamic> data) =>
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
