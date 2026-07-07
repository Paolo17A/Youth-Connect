import 'package:ywda/features/skills/domain/entities/skills_progress.dart';

abstract class UserSkillsRepository {
  Future<SkillsProgress?> getProgress();
  Future<void> saveProgress(SkillsProgress data);
  Future<void> initializeEmpty();
}
