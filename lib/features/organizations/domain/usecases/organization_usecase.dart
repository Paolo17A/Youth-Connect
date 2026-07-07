import 'package:ywda/features/organizations/domain/entities/organization.dart';
import 'package:ywda/features/organizations/domain/repositories/organization_repository.dart';

class OrganizationUseCase {
  const OrganizationUseCase(this._repository);

  final OrganizationRepository _repository;

  Future<List<Organization>> getAllOrganizations() =>
      _repository.getAllOrganizations();

  Future<Organization?> getOrganizationById(String id) =>
      _repository.getOrganizationById(id);
}
