// TODO: Admin-managed organizations (Firestore orgs) — implement next session.
// Covers: org member lists, registration org picker, Firestore doc ID lookup.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/core/error/no_internet_exception.dart';
import 'package:ywda/core/network/connectivity_service.dart';
import 'package:ywda/features/admin_organizations/data/models/admin_organization_model.dart';
import 'package:ywda/features/admin_organizations/domain/entities/admin_organization.dart';

class OrganizationRemoteService {
  OrganizationRemoteService(this._firestore, this._connectivity);

  final FirebaseFirestore _firestore;
  final ConnectivityService _connectivity;

  Future<List<AdminOrganization>> getAllOrganizations() async {
    if (!await _connectivity.isConnected) {
      throw const NoInternetException();
    }
    final snapshot = await _firestore.collection(FirestoreCollections.orgs).get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      return AdminOrganizationModel.fromFirestore(doc.id, data).toEntity();
    }).toList();
  }

  Future<AdminOrganization?> getOrganizationByDocId(String docId) async {
    if (!await _connectivity.isConnected) {
      throw const NoInternetException();
    }
    final doc =
        await _firestore.collection(FirestoreCollections.orgs).doc(docId).get();
    if (!doc.exists) {
      return null;
    }
    return AdminOrganizationModel.fromFirestore(doc.id, doc.data()!)
        .toEntity();
  }

  Future<void> addMember({
    required String orgId,
    required String userId,
  }) async {
    if (!await _connectivity.isConnected) {
      throw const NoInternetException();
    }
    final doc =
        await _firestore.collection(FirestoreCollections.orgs).doc(orgId).get();
    final members =
        List<dynamic>.from(doc.data()?[OrgFields.members] ?? []);
    members.add(userId);
    await _firestore.collection(FirestoreCollections.orgs).doc(orgId).update({
      OrgFields.members: members,
    });
  }
}
