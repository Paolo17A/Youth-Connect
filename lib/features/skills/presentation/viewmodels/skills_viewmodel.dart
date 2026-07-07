import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/features/account/domain/usecases/user_profile_usecase.dart';
import 'package:ywda/features/skills/domain/usecases/user_skills_usecase.dart';

class SkillsViewModel {
  SkillsViewModel(this._skillsUseCase, this._profileUseCase);

  final UserSkillsUseCase _skillsUseCase;
  final UserProfileUseCase _profileUseCase;

  Future<Map<String, dynamic>?> getProgress() => _skillsUseCase.getProgress();

  Future<void> saveProgress(Map<String, dynamic> data) =>
      _skillsUseCase.saveProgress(data);

  Future<List<Map<String, dynamic>>> getClientUsersWithSkills() =>
      _profileUseCase.getClientUsersWithSkills();
}

final skillsViewModelProvider = Provider<SkillsViewModel>(
  (ref) => SkillsViewModel(
    getIt<UserSkillsUseCase>(),
    getIt<UserProfileUseCase>(),
  ),
);
