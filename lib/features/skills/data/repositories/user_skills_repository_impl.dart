import 'package:ywda/core/session/current_session.dart';
import 'package:ywda/features/account/data/services/user_service.dart';
import 'package:ywda/features/skills/domain/repositories/user_skills_repository.dart';

class UserSkillsRepositoryImpl implements UserSkillsRepository {
  UserSkillsRepositoryImpl(this._userService, this._session);

  final UserService _userService;
  final CurrentSession _session;

  String get _uid => _session.requireUserId();

  @override
  Future<Map<String, dynamic>?> getProgress() async {
    final progress = await _userService.getSkillsProgress(_uid);
    return progress.isEmpty ? null : progress;
  }

  @override
  Future<void> saveProgress(Map<String, dynamic> data) =>
      _userService.setSkillsProgress(_uid, data);

  @override
  Future<void> initializeEmpty() =>
      _userService.setSkillsProgress(_uid, {});
}
