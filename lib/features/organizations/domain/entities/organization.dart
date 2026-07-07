import 'package:freezed_annotation/freezed_annotation.dart';

part 'organization.freezed.dart';

@freezed
class Organization with _$Organization {
  const factory Organization({
    required String id,
    required String name,
    required String nature,
    required String contactDetails,
    required String intro,
    required String socMed,
    @Default('') String logoURL,
    @Default('') String coverURL,
  }) = _Organization;
}
