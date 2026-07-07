import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/core/data/cloud_storage_service.dart';
import 'package:ywda/core/session/current_session.dart';
import 'package:ywda/features/account/data/services/user_service.dart';
import 'package:ywda/features/account/domain/repositories/user_profile_repository.dart';

class UserProfileRepositoryImpl implements UserProfileRepository {
  UserProfileRepositoryImpl(
    this._userService,
    this._storageService,
    this._session,
  );

  final UserService _userService;
  final CloudStorageService _storageService;
  final CurrentSession _session;

  String get _uid => _session.requireUserId();

  @override
  Future<Map<String, dynamic>?> getProfile() async {
    final profile = await _userService.getProfile(_uid);
    return profile.isEmpty ? null : profile;
  }

  @override
  Future<void> createProfile(Map<String, dynamic> data) async {
    await _userService.createProfile(_uid, data);
  }

  @override
  Future<void> updateProfile(Map<String, dynamic> data) async {
    await _userService.updateProfile(_uid, data);
  }

  @override
  Future<void> initializeSubcollections() async {
    await _userService.createProfile(_uid, {
      UserFields.accountInitialized: false,
      UserFields.userType: UserTypes.client,
    });
  }

  @override
  Future<bool> usernameExists(String username) =>
      _userService.usernameExists(username);

  @override
  Future<bool> emailExists(String email) => _userService.emailExists(email);

  @override
  Future<void> ensureUserType(String userType) =>
      _userService.ensureUserType(_uid, userType);

  @override
  Future<void> updateDateEmailVerificationSent() =>
      _userService.updateDateEmailVerificationSent(_uid);

  @override
  Future<String> uploadProfileImage({required String filePath}) =>
      _storageService.uploadProfileImage(uid: _uid, filePath: filePath);

  @override
  Future<void> deleteProfileImage() => _storageService.deleteProfileImage(_uid);

  @override
  Future<List<Map<String, dynamic>>> getClientUsersWithSkills() =>
      _userService.getClientUsersWithSkills();
}
