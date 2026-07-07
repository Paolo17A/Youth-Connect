import 'package:ywda/features/account/domain/repositories/user_profile_repository.dart';

class UserProfileUseCase {
  const UserProfileUseCase(this._repository);

  final UserProfileRepository _repository;

  Future<Map<String, dynamic>?> getProfile() => _repository.getProfile();

  Future<void> createProfile(Map<String, dynamic> data) =>
      _repository.createProfile(data);

  Future<void> updateProfile(Map<String, dynamic> data) =>
      _repository.updateProfile(data);

  Future<void> initializeSubcollections() =>
      _repository.initializeSubcollections();

  Future<bool> usernameExists(String username) =>
      _repository.usernameExists(username);

  Future<bool> emailExists(String email) => _repository.emailExists(email);

  Future<void> ensureUserType(String userType) =>
      _repository.ensureUserType(userType);

  Future<void> updateDateEmailVerificationSent() =>
      _repository.updateDateEmailVerificationSent();

  Future<String> uploadProfileImage({required String filePath}) =>
      _repository.uploadProfileImage(filePath: filePath);

  Future<void> deleteProfileImage() => _repository.deleteProfileImage();

  Future<List<Map<String, dynamic>>> getClientUsersWithSkills() =>
      _repository.getClientUsersWithSkills();
}
