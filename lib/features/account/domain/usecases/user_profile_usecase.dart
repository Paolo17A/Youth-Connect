import 'package:ywda/features/account/domain/entities/user_profile.dart';
import 'package:ywda/features/account/domain/repositories/user_profile_repository.dart';

class UserProfileUseCase {
  const UserProfileUseCase(this._repository);

  final UserProfileRepository _repository;

  Future<UserProfile?> getProfile() => _repository.getProfile();

  Future<void> createProfile(UserProfile profile) =>
      _repository.createProfile(profile);

  Future<void> updateProfile(UserProfile profile) =>
      _repository.updateProfile(profile);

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

  Future<List<UserProfile>> getClientUsersWithSkills() =>
      _repository.getClientUsersWithSkills();
}
