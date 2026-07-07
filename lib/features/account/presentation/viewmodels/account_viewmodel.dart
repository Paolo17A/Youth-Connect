import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/features/account/domain/entities/user_profile.dart';
import 'package:ywda/features/account/domain/usecases/user_profile_usecase.dart';

class AccountViewModel {
  AccountViewModel(this._profileUseCase);

  final UserProfileUseCase _profileUseCase;

  Future<UserProfile?> getProfile() => _profileUseCase.getProfile();

  Future<void> updateProfile(UserProfile profile) =>
      _profileUseCase.updateProfile(profile);

  Future<String> uploadProfileImage({required String filePath}) =>
      _profileUseCase.uploadProfileImage(filePath: filePath);

  Future<void> deleteProfileImage() async {
    await _profileUseCase.updateProfile(const UserProfile(profileImageURL: ''));
    await _profileUseCase.deleteProfileImage();
  }
}

final accountViewModelProvider = Provider<AccountViewModel>(
  (ref) => AccountViewModel(getIt<UserProfileUseCase>()),
);
