import 'package:ywda/features/organizations/domain/entities/organization.dart';

abstract class OrganizationRepository {
  Future<List<Organization>> getAllOrganizations();

  Future<Organization?> getOrganizationById(String id);
}
