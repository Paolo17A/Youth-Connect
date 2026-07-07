import 'package:ywda/features/admin_organizations/domain/entities/admin_organization.dart';
import 'package:ywda/features/admin_organizations/domain/repositories/admin_organization_repository.dart';

class AdminOrganizationUseCase {
  const AdminOrganizationUseCase(this._repository);

  final AdminOrganizationRepository _repository;

  Future<List<AdminOrganization>> getAllNetworkOrganizations() =>
      _repository.getAllNetworkOrganizations();

  Future<AdminOrganization?> getOrganizationByDocId(String docId) =>
      _repository.getOrganizationByDocId(docId);

  Future<void> addMember({required String orgId}) =>
      _repository.addMember(orgId: orgId);
}
