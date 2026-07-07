import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ywda/core/data/firestore_schema.dart';

class SurveyService {
  SurveyService(this._firestore);

  final FirebaseFirestore _firestore;

  Future<List<Map<String, dynamic>>> getAllSurveys() async {
    final snapshot = await _firestore.collection(FirestoreCollections.surveys).get();
    return snapshot.docs
        .map((doc) => {FirestoreMetaFields.id: doc.id, ...doc.data()})
        .toList();
  }

  Future<Map<String, dynamic>?> getSurveyById(String id) async {
    final doc = await _firestore.collection(FirestoreCollections.surveys).doc(id).get();
    if (!doc.exists) return null;
    return {FirestoreMetaFields.id: doc.id, ...doc.data()!};
  }
}
