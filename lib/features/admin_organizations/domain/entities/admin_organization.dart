// TODO: Admin-managed organizations (Firestore orgs) — implement next session.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_organization.freezed.dart';

@freezed
class AdminOrganization with _$AdminOrganization {
  const factory AdminOrganization({
    required String docId,
    required String name,
    required String nature,
    required String contactDetails,
    required String intro,
    required String socMed,
    @Default('') String logoURL,
    @Default('') String coverURL,
    @Default([]) List<String> members,
  }) = _AdminOrganization;
}
