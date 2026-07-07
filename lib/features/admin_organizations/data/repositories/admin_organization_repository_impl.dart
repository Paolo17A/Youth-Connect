import 'package:ywda/core/network/connectivity_service.dart';
import 'package:ywda/core/session/current_session.dart';
import 'package:ywda/features/admin_organizations/data/services/organization_remote_service.dart';
import 'package:ywda/features/admin_organizations/domain/entities/admin_organization.dart';
import 'package:ywda/features/admin_organizations/domain/repositories/admin_organization_repository.dart';

class AdminOrganizationRepositoryImpl implements AdminOrganizationRepository {
  AdminOrganizationRepositoryImpl(
    this._remoteService,
    this._connectivity,
    this._session,
  );

  final OrganizationRemoteService _remoteService;
  final ConnectivityService _connectivity;
  final CurrentSession _session;

  @override
  Future<List<AdminOrganization>> getAllNetworkOrganizations() {
    return _remoteService.getAllOrganizations();
  }

  @override
  Future<AdminOrganization?> getOrganizationByDocId(String docId) {
    return _remoteService.getOrganizationByDocId(docId);
  }

  @override
  Future<void> addMember({required String orgId}) async {
    if (!await _connectivity.isConnected) {
      throw Exception('No internet connection');
    }
    await _remoteService.addMember(orgId: orgId, userId: _session.requireUserId());
  }
}
