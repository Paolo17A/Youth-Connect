import 'package:ywda/features/organizations/data/services/organization_local_service.dart';
import 'package:ywda/features/organizations/domain/entities/organization.dart';
import 'package:ywda/features/organizations/domain/repositories/organization_repository.dart';

class OrganizationRepositoryImpl implements OrganizationRepository {
  OrganizationRepositoryImpl(this._localService);

  final OrganizationLocalService _localService;
  List<Organization>? _cache;

  @override
  Future<List<Organization>> getAllOrganizations() async {
    _cache ??= (await _localService.loadOrganizations())
        .map((model) => model.toEntity())
        .toList();
    return List.unmodifiable(_cache!);
  }

  @override
  Future<Organization?> getOrganizationById(String id) async {
    final organizations = await getAllOrganizations();
    for (final organization in organizations) {
      if (organization.id == id) {
        return organization;
      }
    }
    return null;
  }
}
