import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ywda/features/organizations/domain/entities/organization.dart';

part 'selected_organization_state.freezed.dart';

@freezed
class SelectedOrganizationState with _$SelectedOrganizationState {
  const factory SelectedOrganizationState.loading() =
      SelectedOrganizationLoading;

  const factory SelectedOrganizationState.failure(String message) =
      SelectedOrganizationFailure;

  const factory SelectedOrganizationState.noConnectionOnInit() =
      SelectedOrganizationNoConnectionOnInit;

  const factory SelectedOrganizationState.noConnectionOnAction() =
      SelectedOrganizationNoConnectionOnAction;

  const factory SelectedOrganizationState.success(Organization organization) =
      SelectedOrganizationSuccess;
}
