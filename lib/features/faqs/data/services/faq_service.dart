import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ywda/core/data/firestore_schema.dart';

class FaqService {
  FaqService(this._firestore);

  final FirebaseFirestore _firestore;

  Future<List<Map<String, dynamic>>> getAllFaqs() async {
    final snapshot = await _firestore.collection(FirestoreCollections.faqs).get();
    return snapshot.docs
        .map((doc) => {FirestoreMetaFields.id: doc.id, ...doc.data()})
        .toList();
  }
}
