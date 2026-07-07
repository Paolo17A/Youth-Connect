import 'package:ywda/features/skills/domain/entities/skills_progress.dart';
import 'package:ywda/features/skills/domain/repositories/user_skills_repository.dart';

class UserSkillsUseCase {
  const UserSkillsUseCase(this._repository);

  final UserSkillsRepository _repository;

  Future<SkillsProgress?> getProgress() => _repository.getProgress();

  Future<void> saveProgress(SkillsProgress data) =>
      _repository.saveProgress(data);

  Future<void> initializeEmpty() => _repository.initializeEmpty();
}
