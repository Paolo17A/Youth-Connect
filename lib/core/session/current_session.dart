import 'package:ywda/features/auth/domain/repositories/auth_repository.dart';

abstract class CurrentSession {
  String? get userId;

  String requireUserId();
}

class CurrentSessionImpl implements CurrentSession {
  CurrentSessionImpl(this._authRepository);

  final AuthRepository _authRepository;

  @override
  String? get userId => _authRepository.currentUserId;

  @override
  String requireUserId() {
    final uid = userId;
    if (uid == null) {
      throw StateError('No authenticated session');
    }
    return uid;
  }
}
