import 'package:ywda/features/admin_organizations/domain/entities/admin_organization.dart';

abstract class AdminOrganizationRepository {
  Future<List<AdminOrganization>> getAllNetworkOrganizations();

  Future<AdminOrganization?> getOrganizationByDocId(String docId);

  Future<void> addMember({required String orgId});
}
