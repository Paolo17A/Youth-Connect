import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/features/organizations/domain/entities/organization.dart';

part 'organization_model.freezed.dart';
part 'organization_model.g.dart';

@freezed
class OrganizationModel with _$OrganizationModel {
  const OrganizationModel._();

  const factory OrganizationModel({
    required String id,
    required String name,
    required String nature,
    required String contactDetails,
    required String intro,
    required String socMed,
    @Default('') String logoURL,
    @Default('') String coverURL,
  }) = _OrganizationModel;

  factory OrganizationModel.fromJson(Map<String, dynamic> json) =>
      _$OrganizationModelFromJson(json);

  factory OrganizationModel.fromEntity(Organization entity) =>
      OrganizationModel(
        id: entity.id,
        name: entity.name,
        nature: entity.nature,
        contactDetails: entity.contactDetails,
        intro: entity.intro,
        socMed: entity.socMed,
        logoURL: entity.logoURL,
        coverURL: entity.coverURL,
      );

  Organization toEntity() => Organization(
        id: id,
        name: name,
        nature: nature,
        contactDetails: contactDetails,
        intro: intro,
        socMed: socMed,
        logoURL: logoURL,
        coverURL: coverURL,
      );
}
