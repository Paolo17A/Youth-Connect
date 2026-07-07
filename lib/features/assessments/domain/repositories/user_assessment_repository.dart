abstract class UserAssessmentRepository {
  Future<Map<String, dynamic>?> getAssessmentDoc(String docName);
  Future<void> saveAssessmentDoc(String docName, Map<String, dynamic> data);
  Future<Map<String, dynamic>> getGenderDevelopment();
  Future<void> setGenderDevelopment(Map<String, dynamic> data);
  Future<Map<String, dynamic>> getEmotionTracker();
  Future<void> setEmotionTracker(Map<String, dynamic> data);
  Future<Map<String, dynamic>> getPsychometric();
  Future<void> setPsychometric(Map<String, dynamic> data);
  Future<void> updatePsychometricFields(Map<String, dynamic> fields);
  Future<Map<String, dynamic>> getSelfIdentification();
  Future<void> setSelfIdentification(Map<String, dynamic> data);
  Future<String> uploadPersonalShieldImage({
    required String parameter,
    required String filePath,
  });
}
