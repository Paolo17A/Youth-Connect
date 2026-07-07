// TODO: Admin-managed organizations (Firestore orgs) — implement next session.

import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/features/admin_organizations/domain/entities/admin_organization.dart';

class AdminOrganizationModel {
  const AdminOrganizationModel({
    required this.docId,
    required this.name,
    required this.nature,
    required this.contactDetails,
    required this.intro,
    required this.socMed,
    this.logoURL = '',
    this.coverURL = '',
    this.members = const [],
  });

  final String docId;
  final String name;
  final String nature;
  final String contactDetails;
  final String intro;
  final String socMed;
  final String logoURL;
  final String coverURL;
  final List<String> members;

  factory AdminOrganizationModel.fromFirestore(
    String docId,
    Map<String, dynamic> data,
  ) {
    return AdminOrganizationModel(
      docId: docId,
      name: '${data[OrgFields.name] ?? ''}',
      nature: '${data[OrgFields.nature] ?? ''}',
      contactDetails: '${data[OrgFields.contactDetails] ?? ''}',
      intro: '${data[OrgFields.intro] ?? ''}',
      socMed: '${data[OrgFields.socMed] ?? ''}',
      logoURL: '${data[OrgFields.logoURL] ?? ''}',
      coverURL: '${data[OrgFields.coverURL] ?? ''}',
      members: (data[OrgFields.members] as List<dynamic>? ?? [])
          .map((member) => '$member')
          .toList(),
    );
  }

  factory AdminOrganizationModel.fromEntity(AdminOrganization entity) {
    return AdminOrganizationModel(
      docId: entity.docId,
      name: entity.name,
      nature: entity.nature,
      contactDetails: entity.contactDetails,
      intro: entity.intro,
      socMed: entity.socMed,
      logoURL: entity.logoURL,
      coverURL: entity.coverURL,
      members: entity.members,
    );
  }

  AdminOrganization toEntity() => AdminOrganization(
        docId: docId,
        name: name,
        nature: nature,
        contactDetails: contactDetails,
        intro: intro,
        socMed: socMed,
        logoURL: logoURL,
        coverURL: coverURL,
        members: members,
      );
}
