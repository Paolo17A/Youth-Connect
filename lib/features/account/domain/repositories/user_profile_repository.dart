import 'package:ywda/features/account/domain/entities/user_profile.dart';

abstract class UserProfileRepository {
  Future<UserProfile?> getProfile();
  Future<void> createProfile(UserProfile profile);
  Future<void> updateProfile(UserProfile profile);
  Future<void> initializeSubcollections();
  Future<bool> usernameExists(String username);
  Future<bool> emailExists(String email);
  Future<void> ensureUserType(String userType);
  Future<void> updateDateEmailVerificationSent();
  Future<String> uploadProfileImage({required String filePath});
  Future<void> deleteProfileImage();
  Future<List<UserProfile>> getClientUsersWithSkills();
}
