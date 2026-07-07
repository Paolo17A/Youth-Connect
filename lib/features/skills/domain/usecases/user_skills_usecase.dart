import 'package:ywda/features/skills/domain/repositories/user_skills_repository.dart';

class UserSkillsUseCase {
  const UserSkillsUseCase(this._repository);

  final UserSkillsRepository _repository;

  Future<Map<String, dynamic>?> getProgress() => _repository.getProgress();

  Future<void> saveProgress(Map<String, dynamic> data) =>
      _repository.saveProgress(data);

  Future<void> initializeEmpty() => _repository.initializeEmpty();
}
