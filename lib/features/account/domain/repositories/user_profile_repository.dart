abstract class UserProfileRepository {
  Future<Map<String, dynamic>?> getProfile();
  Future<void> createProfile(Map<String, dynamic> data);
  Future<void> updateProfile(Map<String, dynamic> data);
  Future<void> initializeSubcollections();
  Future<bool> usernameExists(String username);
  Future<bool> emailExists(String email);
  Future<void> ensureUserType(String userType);
  Future<void> updateDateEmailVerificationSent();
  Future<String> uploadProfileImage({required String filePath});
  Future<void> deleteProfileImage();
  Future<List<Map<String, dynamic>>> getClientUsersWithSkills();
}
