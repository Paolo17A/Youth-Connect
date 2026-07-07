import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_result.freezed.dart';

@freezed
class LoginResult with _$LoginResult {
  const factory LoginResult.success({
    required String uid,
    required String email,
    required bool accountInitialized,
  }) = LoginSuccess;

  const factory LoginResult.usernameNotFound(String username) =
      LoginUsernameNotFound;

  const factory LoginResult.adminRejected() = LoginAdminRejected;

  const factory LoginResult.emailVerificationPending({
    required String message,
  }) = LoginEmailVerificationPending;

  const factory LoginResult.failure(String message) = LoginFailure;
}
