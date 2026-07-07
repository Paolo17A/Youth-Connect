import 'package:firebase_auth/firebase_auth.dart';
import 'package:ywda/features/auth/domain/repositories/auth_repository.dart';

class AuthUseCase {
  const AuthUseCase(this._repository);

  final AuthRepository _repository;

  Stream<User?> authStateChanges() => _repository.authStateChanges();

  User? get currentUser => _repository.currentUser;

  String? get currentUserId => _repository.currentUserId;

  bool get isEmailVerified => _repository.isEmailVerified;

  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) =>
      _repository.signInWithEmailAndPassword(email: email, password: password);

  Future<UserCredential> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) =>
      _repository.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

  Future<void> sendPasswordResetEmail(String email) =>
      _repository.sendPasswordResetEmail(email);

  Future<void> sendEmailVerification() => _repository.sendEmailVerification();

  Future<void> signOut() => _repository.signOut();

  Future<String?> findEmailByUsername(String username) =>
      _repository.findEmailByUsername(username);
}
