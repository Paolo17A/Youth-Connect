import 'package:ywda/core/session/current_session.dart';
import 'package:ywda/features/account/data/services/user_service.dart';
import 'package:ywda/features/skills/data/models/skills_progress_model.dart';
import 'package:ywda/features/skills/domain/entities/skills_progress.dart';
import 'package:ywda/features/skills/domain/repositories/user_skills_repository.dart';

class UserSkillsRepositoryImpl implements UserSkillsRepository {
  UserSkillsRepositoryImpl(this._userService, this._session);

  final UserService _userService;
  final CurrentSession _session;

  String get _uid => _session.requireUserId();

  @override
  Future<SkillsProgress?> getProgress() async {
    final progress = await _userService.getSkillsProgress(_uid);
    if (progress.isEmpty) return null;
    return SkillsProgressModel.fromFirestoreJson(progress).toEntity();
  }

  @override
  Future<void> saveProgress(SkillsProgress data) async {
    await _userService.setSkillsProgress(
      _uid,
      SkillsProgressModel.fromEntity(data).toFirestoreJson(),
    );
  }

  @override
  Future<void> initializeEmpty() =>
      _userService.setSkillsProgress(_uid, {});
}
