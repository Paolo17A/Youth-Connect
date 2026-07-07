import 'package:firebase_auth/firebase_auth.dart';
import 'package:ywda/features/auth/data/services/auth_service.dart';
import 'package:ywda/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._authService);

  final AuthService _authService;

  @override
  Stream<User?> authStateChanges() => _authService.authStateChanges();

  @override
  User? get currentUser => _authService.currentUser;

  @override
  String? get currentUserId => _authService.currentUserId;

  @override
  bool get isEmailVerified => _authService.isEmailVerified;

  @override
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) =>
      _authService.signInWithEmailAndPassword(email: email, password: password);

  @override
  Future<UserCredential> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) =>
      _authService.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

  @override
  Future<void> sendPasswordResetEmail(String email) =>
      _authService.sendPasswordResetEmail(email);

  @override
  Future<void> sendEmailVerification() => _authService.sendEmailVerification();

  @override
  Future<void> signOut() => _authService.signOut();

  @override
  Future<String?> findEmailByUsername(String username) =>
      _authService.findEmailByUsername(username);
}
