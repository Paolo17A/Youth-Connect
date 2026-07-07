abstract class UserSkillsRepository {
  Future<Map<String, dynamic>?> getProgress();
  Future<void> saveProgress(Map<String, dynamic> data);
  Future<void> initializeEmpty();
}
