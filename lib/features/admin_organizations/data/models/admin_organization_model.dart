// TODO: Admin-managed organizations (Firestore orgs) — implement next session.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/features/admin_organizations/domain/entities/admin_organization.dart';

part 'admin_organization_model.freezed.dart';
part 'admin_organization_model.g.dart';

List<String> _membersFromJson(List<dynamic>? json) =>
    json?.map((member) => '$member').toList() ?? [];

@freezed
class AdminOrganizationModel with _$AdminOrganizationModel {
  const AdminOrganizationModel._();

  const factory AdminOrganizationModel({
    @JsonKey(name: FirestoreMetaFields.id) required String docId,
    @JsonKey(name: OrgFields.name) required String name,
    @JsonKey(name: OrgFields.nature) required String nature,
    @JsonKey(name: OrgFields.contactDetails) required String contactDetails,
    @JsonKey(name: OrgFields.intro) required String intro,
    @JsonKey(name: OrgFields.socMed) required String socMed,
    @JsonKey(name: OrgFields.logoURL) @Default('') String logoURL,
    @JsonKey(name: OrgFields.coverURL) @Default('') String coverURL,
    @JsonKey(name: OrgFields.members, fromJson: _membersFromJson)
    @Default([])
    List<String> members,
  }) = _AdminOrganizationModel;

  factory AdminOrganizationModel.fromJson(Map<String, dynamic> json) =>
      _$AdminOrganizationModelFromJson(json);

  factory AdminOrganizationModel.fromFirestore(
    String docId,
    Map<String, dynamic> data,
  ) =>
      AdminOrganizationModel.fromJson({
        FirestoreMetaFields.id: docId,
        ...data,
      });

  factory AdminOrganizationModel.fromEntity(AdminOrganization entity) =>
      AdminOrganizationModel(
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
