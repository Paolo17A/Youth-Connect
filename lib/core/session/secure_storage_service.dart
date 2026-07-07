import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  static const sessionUidKey = 'session_uid';
  static const sessionEmailKey = 'session_email';
  static const accountInitializedKey = 'account_initialized';

  Future<void> saveSession({
    required String uid,
    required String email,
    required bool accountInitialized,
  }) async {
    await _storage.write(key: sessionUidKey, value: uid);
    await _storage.write(key: sessionEmailKey, value: email);
    await _storage.write(
      key: accountInitializedKey,
      value: accountInitialized.toString(),
    );
  }

  Future<Map<String, String?>> readSession() async {
    return {
      sessionUidKey: await _storage.read(key: sessionUidKey),
      sessionEmailKey: await _storage.read(key: sessionEmailKey),
      accountInitializedKey: await _storage.read(key: accountInitializedKey),
    };
  }

  Future<void> clearSession() async {
    await _storage.delete(key: sessionUidKey);
    await _storage.delete(key: sessionEmailKey);
    await _storage.delete(key: accountInitializedKey);
  }
}
