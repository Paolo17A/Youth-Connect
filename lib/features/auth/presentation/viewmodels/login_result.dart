sealed class LoginResult {
  const LoginResult();
}

class LoginSuccess extends LoginResult {
  const LoginSuccess({
    required this.uid,
    required this.email,
    required this.accountInitialized,
  });

  final String uid;
  final String email;
  final bool accountInitialized;
}

class LoginUsernameNotFound extends LoginResult {
  const LoginUsernameNotFound(this.username);
  final String username;
}

class LoginAdminRejected extends LoginResult {
  const LoginAdminRejected();
}

class LoginEmailVerificationPending extends LoginResult {
  const LoginEmailVerificationPending({required this.message});
  final String message;
}

class LoginFailure extends LoginResult {
  const LoginFailure(this.message);
  final String message;
}
