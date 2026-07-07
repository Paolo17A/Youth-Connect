import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:ywda/core/data/firestore_schema.dart';

class CloudStorageService {
  CloudStorageService(this._storage);

  final FirebaseStorage _storage;

  Future<String> uploadProfileImage({
    required String uid,
    required String filePath,
  }) async {
    final ref = _storage.ref().child(StoragePaths.profilePics).child(uid);
    final snapshot = await ref.putFile(File(filePath));
    return snapshot.ref.getDownloadURL();
  }

  Future<void> deleteProfileImage(String uid) async {
    await _storage.ref().child(StoragePaths.profilePics).child(uid).delete();
  }

  Future<String> uploadPersonalShieldImage({
    required String uid,
    required String parameter,
    required String filePath,
  }) async {
    final ref = _storage
        .ref()
        .child(StoragePaths.shieldEntries)
        .child(uid)
        .child(parameter);
    final snapshot = await ref.putFile(File(filePath));
    return snapshot.ref.getDownloadURL();
  }
}
