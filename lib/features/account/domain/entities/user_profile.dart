import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';

@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    String? uid,
    int? schemaVersion,
    bool? accountInitialized,
    String? userType,
    String? username,
    String? email,
    String? firstName,
    String? middleName,
    String? lastName,
    DateTime? birthday,
    String? gender,
    String? civilStatus,
    String? city,
    String? school,
    String? organization,
    String? categoryGeneral,
    String? categorySpecific,
    String? orgPosition,
    String? profileImageURL,
    DateTime? dateEmailVerificationSent,
    Map<String, dynamic>? skillsDeveloped,
  }) = _UserProfile;
}
