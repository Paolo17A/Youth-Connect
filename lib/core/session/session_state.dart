import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_state.freezed.dart';

@freezed
class SessionState with _$SessionState {
  const factory SessionState.loading() = SessionLoading;

  const factory SessionState.failure(String message) = SessionFailure;

  const factory SessionState.noConnectionOnInit() = SessionNoConnectionOnInit;

  const factory SessionState.noConnectionOnAction() = SessionNoConnectionOnAction;

  const factory SessionState.unauthenticated() = SessionUnauthenticated;

  const factory SessionState.authenticated({
    required String uid,
    required String email,
    required bool accountInitialized,
  }) = SessionAuthenticated;
}
