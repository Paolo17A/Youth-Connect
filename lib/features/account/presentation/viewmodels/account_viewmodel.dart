import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/features/account/domain/usecases/user_profile_usecase.dart';

class AccountViewModel {
  AccountViewModel(this._profileUseCase);

  final UserProfileUseCase _profileUseCase;

  Future<Map<String, dynamic>?> getProfile() => _profileUseCase.getProfile();

  Future<void> updateProfile(Map<String, dynamic> data) =>
      _profileUseCase.updateProfile(data);

  Future<String> uploadProfileImage({required String filePath}) =>
      _profileUseCase.uploadProfileImage(filePath: filePath);

  Future<void> deleteProfileImage() async {
    await _profileUseCase.updateProfile({'profileImageURL': ''});
    await _profileUseCase.deleteProfileImage();
  }
}

final accountViewModelProvider = Provider<AccountViewModel>(
  (ref) => AccountViewModel(getIt<UserProfileUseCase>()),
);
