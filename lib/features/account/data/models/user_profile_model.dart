import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/core/data/firestore_schema.dart';
import 'package:ywda/core/data/json_converters.dart';
import 'package:ywda/features/account/domain/entities/user_profile.dart';

part 'user_profile_model.freezed.dart';
part 'user_profile_model.g.dart';

@freezed
class UserProfileModel with _$UserProfileModel {
  const UserProfileModel._();

  const factory UserProfileModel({
    @JsonKey(name: FirestoreMetaFields.id) String? uid,
    @JsonKey(name: UserFields.schemaVersion) int? schemaVersion,
    @JsonKey(name: UserFields.accountInitialized) bool? accountInitialized,
    @JsonKey(name: UserFields.userType) String? userType,
    @JsonKey(name: UserFields.username) String? username,
    @JsonKey(name: UserFields.email) String? email,
    @JsonKey(name: UserFields.firstName) String? firstName,
    @JsonKey(name: UserFields.middleName) String? middleName,
    @JsonKey(name: UserFields.lastName) String? lastName,
    @JsonKey(name: UserFields.birthday)
    @FirestoreDateTimeConverter()
    DateTime? birthday,
    @JsonKey(name: UserFields.gender) String? gender,
    @JsonKey(name: UserFields.civilStatus) String? civilStatus,
    @JsonKey(name: UserFields.city) String? city,
    @JsonKey(name: UserFields.school) String? school,
    @JsonKey(name: UserFields.organization) String? organization,
    @JsonKey(name: UserFields.categoryGeneral) String? categoryGeneral,
    @JsonKey(name: UserFields.categorySpecific) String? categorySpecific,
    @JsonKey(name: UserFields.orgPosition) String? orgPosition,
    @JsonKey(name: UserFields.profileImageURL) String? profileImageURL,
    @JsonKey(name: UserFields.dateEmailVerificationSent)
    @FirestoreDateTimeConverter()
    DateTime? dateEmailVerificationSent,
    @JsonKey(name: UserFields.skillsDeveloped)
    Map<String, dynamic>? skillsDeveloped,
  }) = _UserProfileModel;

  factory UserProfileModel.fromJson(Map<String, dynamic> json) =>
      _$UserProfileModelFromJson(json);

  factory UserProfileModel.fromEntity(UserProfile entity) => UserProfileModel(
        uid: entity.uid,
        schemaVersion: entity.schemaVersion,
        accountInitialized: entity.accountInitialized,
        userType: entity.userType,
        username: entity.username,
        email: entity.email,
        firstName: entity.firstName,
        middleName: entity.middleName,
        lastName: entity.lastName,
        birthday: entity.birthday,
        gender: entity.gender,
        civilStatus: entity.civilStatus,
        city: entity.city,
        school: entity.school,
        organization: entity.organization,
        categoryGeneral: entity.categoryGeneral,
        categorySpecific: entity.categorySpecific,
        orgPosition: entity.orgPosition,
        profileImageURL: entity.profileImageURL,
        dateEmailVerificationSent: entity.dateEmailVerificationSent,
        skillsDeveloped: entity.skillsDeveloped,
      );

  UserProfile toEntity() => UserProfile(
        uid: uid,
        schemaVersion: schemaVersion,
        accountInitialized: accountInitialized,
        userType: userType,
        username: username,
        email: email,
        firstName: firstName,
        middleName: middleName,
        lastName: lastName,
        birthday: birthday,
        gender: gender,
        civilStatus: civilStatus,
        city: city,
        school: school,
        organization: organization,
        categoryGeneral: categoryGeneral,
        categorySpecific: categorySpecific,
        orgPosition: orgPosition,
        profileImageURL: profileImageURL,
        dateEmailVerificationSent: dateEmailVerificationSent,
        skillsDeveloped: skillsDeveloped,
      );

  /// Only non-null fields — safe for Firestore merge updates.
  Map<String, dynamic> toFirestorePatch() =>
      stripNullFields(toJson());
}
