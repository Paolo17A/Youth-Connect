import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/features/account/domain/usecases/user_profile_usecase.dart';
import 'package:ywda/features/admin_organizations/domain/usecases/admin_organization_usecase.dart';
import 'package:ywda/features/auth/domain/usecases/auth_usecase.dart';
import 'package:ywda/features/auth/presentation/viewmodels/login_result.dart';

class AuthViewModel {
  AuthViewModel(
    this._authUseCase,
    this._profileUseCase,
    this._adminOrgUseCase,
  );

  final AuthUseCase _authUseCase;
  final UserProfileUseCase _profileUseCase;
  final AdminOrganizationUseCase _adminOrgUseCase;

  Future<LoginResult> login({
    required String identifier,
    required String password,
  }) async {
    try {
      final isUsername = !identifier.contains('@') && !identifier.contains('.com');

      if (isUsername) {
        final email = await _authUseCase.findEmailByUsername(identifier);
        if (email == null) {
          return LoginResult.usernameNotFound(identifier);
        }
        await _authUseCase.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
      } else {
        await _authUseCase.signInWithEmailAndPassword(
          email: identifier,
          password: password,
        );
      }

      final uid = _authUseCase.currentUserId!;
      final profile = await _profileUseCase.getProfile();
      final userData = profile ?? {};

      if (!userData.containsKey('userType')) {
        await _profileUseCase.ensureUserType('CLIENT');
      } else if (userData['userType'] == 'ADMIN') {
        await _authUseCase.signOut();
        return const LoginResult.adminRejected();
      }

      if (!_authUseCase.isEmailVerified) {
        if (userData.containsKey('dateEmailVerificationSent')) {
          final sentAt = userData['dateEmailVerificationSent'];
          final sentDate = sentAt is DateTime
              ? sentAt
              : (sentAt as dynamic).toDate() as DateTime;
          if (DateTime.now().difference(sentDate).inMinutes < 50) {
            await _authUseCase.signOut();
            return const LoginResult.emailVerificationPending(
              message:
                  'Please check your email for the email verification link.',
            );
          }
          await _profileUseCase.updateDateEmailVerificationSent();
          await _authUseCase.sendEmailVerification();
          await _authUseCase.signOut();
          return const LoginResult.emailVerificationPending(
            message:
                'A new email verification link has been sent to your email.',
          );
        }

        await _profileUseCase.updateDateEmailVerificationSent();
        await _authUseCase.sendEmailVerification();
        await _authUseCase.signOut();
        return const LoginResult.emailVerificationPending(
          message: 'A verification link has been sent to your email.',
        );
      }

      return LoginResult.success(
        uid: uid,
        email: _authUseCase.currentUser?.email ??
            userData['email'] as String? ??
            '',
        accountInitialized: userData['accountInitialized'] == true,
      );
    } catch (e) {
      return LoginResult.failure(e.toString());
    }
  }

  Future<bool> usernameExists(String username) =>
      _profileUseCase.usernameExists(username);

  Future<bool> emailExists(String email) => _profileUseCase.emailExists(email);

  Future<void> sendPasswordResetIfEmailExists(String email) async {
    final exists = await _profileUseCase.emailExists(email.trim());
    if (!exists) {
      throw Exception('No user with email address \'$email\' found.');
    }
    await _authUseCase.sendPasswordResetEmail(email.trim());
  }

  Future<void> completeRegistration({
    required String email,
    required String password,
    required String username,
    required Map<String, dynamic> profileData,
    required String orgId,
  }) async {
    await _authUseCase.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await _profileUseCase.createProfile({
      ...profileData,
      'accountInitialized': true,
      'userType': 'CLIENT',
      'username': username,
      'email': email,
      'dateEmailVerificationSent': DateTime.now(),
      'profileImageURL': '',
    });

    await _authUseCase.sendEmailVerification();
    await _adminOrgUseCase.addMember(orgId: orgId);
  }
}

final authViewModelProvider = Provider<AuthViewModel>(
  (ref) => AuthViewModel(
    getIt<AuthUseCase>(),
    getIt<UserProfileUseCase>(),
    getIt<AdminOrganizationUseCase>(),
  ),
);
