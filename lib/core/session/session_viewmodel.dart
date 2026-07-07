import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/core/network/connectivity_service.dart';
import 'package:ywda/core/session/secure_storage_service.dart';
import 'package:ywda/core/session/session_state.dart';
import 'package:ywda/features/auth/domain/usecases/auth_usecase.dart';

class SessionViewModel extends StateNotifier<SessionState> {
  SessionViewModel()
      : _authUseCase = getIt<AuthUseCase>(),
        _secureStorage = getIt<SecureStorageService>(),
        _connectivity = getIt<ConnectivityService>(),
        super(const SessionState.loading()) {
    _authUseCase.authStateChanges().listen((_) => initialize());
  }

  final AuthUseCase _authUseCase;
  final SecureStorageService _secureStorage;
  final ConnectivityService _connectivity;
  SessionState? _lastStableState;

  Future<void> initialize() async {
    if (!await _connectivity.isConnected) {
      state = const SessionState.noConnectionOnInit();
      return;
    }

    state = const SessionState.loading();

    try {
      final user = _authUseCase.currentUser;
      if (user == null) {
        await _secureStorage.clearSession();
        state = const SessionState.unauthenticated();
        _lastStableState = state;
        return;
      }

      final stored = await _secureStorage.readSession();
      final accountInitialized =
          stored[SecureStorageService.accountInitializedKey] == 'true';

      state = SessionState.authenticated(
        uid: user.uid,
        email: user.email ?? stored[SecureStorageService.sessionEmailKey] ?? '',
        accountInitialized: accountInitialized,
      );
      _lastStableState = state;
    } catch (e) {
      state = SessionState.failure(e.toString());
    }
  }

  Future<void> saveSession({
    required String uid,
    required String email,
    required bool accountInitialized,
  }) async {
    await _secureStorage.saveSession(
      uid: uid,
      email: email,
      accountInitialized: accountInitialized,
    );
    state = SessionState.authenticated(
      uid: uid,
      email: email,
      accountInitialized: accountInitialized,
    );
    _lastStableState = state;
  }

  Future<void> clearSession() async {
    await _authUseCase.signOut();
    await _secureStorage.clearSession();
    state = const SessionState.unauthenticated();
    _lastStableState = state;
  }

  void dismissOfflineAction() {
    state = _lastStableState ?? const SessionState.unauthenticated();
  }
}

final sessionViewModelProvider =
    StateNotifierProvider<SessionViewModel, SessionState>(
  (_) => SessionViewModel(),
);
