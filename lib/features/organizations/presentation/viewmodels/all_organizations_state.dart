import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/features/organizations/domain/entities/organization.dart';

part 'all_organizations_state.freezed.dart';

@freezed
class AllOrganizationsState with _$AllOrganizationsState {
  const factory AllOrganizationsState.loading() = AllOrganizationsLoading;

  const factory AllOrganizationsState.failure(String message) =
      AllOrganizationsFailure;

  const factory AllOrganizationsState.noConnectionOnInit() =
      AllOrganizationsNoConnectionOnInit;

  const factory AllOrganizationsState.noConnectionOnAction() =
      AllOrganizationsNoConnectionOnAction;

  const factory AllOrganizationsState.success({
    required List<Organization> organizations,
    required List<Organization> filtered,
  }) = AllOrganizationsSuccess;
}
