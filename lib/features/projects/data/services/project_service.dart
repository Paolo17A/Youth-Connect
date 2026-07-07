import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ywda/core/data/firestore_schema.dart';

class ProjectService {
  ProjectService(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _projects =>
      _firestore.collection(FirestoreCollections.projects);

  Future<List<Map<String, dynamic>>> getAllProjects() async {
    final snapshot = await _projects.get();
    return snapshot.docs
        .map((doc) => {FirestoreMetaFields.id: doc.id, ...doc.data()})
        .toList();
  }

  Future<Map<String, dynamic>?> getProjectById(String id) async {
    final doc = await _projects.doc(id).get();
    if (!doc.exists) return null;
    return {FirestoreMetaFields.id: doc.id, ...doc.data()!};
  }

  Future<void> updateParticipants(
    String projectId,
    List<dynamic> participants,
  ) async {
    await _projects.doc(projectId).update({
      ProjectFields.participants: participants,
    });
  }

  Future<Map<String, dynamic>?> getUserById(String uid) async {
    final doc =
        await _firestore.collection(FirestoreCollections.users).doc(uid).get();
    if (!doc.exists) return null;
    return doc.data();
  }

  Future<Map<String, dynamic>?> getOrganizationById(String orgId) async {
    final doc =
        await _firestore.collection(FirestoreCollections.orgs).doc(orgId).get();
    if (!doc.exists) return null;
    return doc.data();
  }
}
