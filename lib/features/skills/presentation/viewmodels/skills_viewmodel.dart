import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/features/account/domain/entities/user_profile.dart';
import 'package:ywda/features/account/domain/usecases/user_profile_usecase.dart';
import 'package:ywda/features/skills/domain/entities/skills_progress.dart';
import 'package:ywda/features/skills/domain/usecases/user_skills_usecase.dart';

class SkillsViewModel {
  SkillsViewModel(this._skillsUseCase, this._profileUseCase);

  final UserSkillsUseCase _skillsUseCase;
  final UserProfileUseCase _profileUseCase;

  Future<SkillsProgress?> getProgress() => _skillsUseCase.getProgress();

  Future<void> saveProgress(SkillsProgress data) =>
      _skillsUseCase.saveProgress(data);

  Future<List<UserProfile>> getClientUsersWithSkills() =>
      _profileUseCase.getClientUsersWithSkills();
}

final skillsViewModelProvider = Provider<SkillsViewModel>(
  (ref) => SkillsViewModel(
    getIt<UserSkillsUseCase>(),
    getIt<UserProfileUseCase>(),
  ),
);
