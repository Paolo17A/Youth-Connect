import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/core/network/connectivity_service.dart';
import 'package:ywda/features/organizations/domain/usecases/organization_usecase.dart';
import 'package:ywda/features/organizations/presentation/viewmodels/selected_organization_state.dart';

class SelectedOrganizationViewModel
    extends StateNotifier<SelectedOrganizationState> {
  SelectedOrganizationViewModel(this.orgId)
      : _organizationUseCase = getIt<OrganizationUseCase>(),
        _connectivity = getIt<ConnectivityService>(),
        super(const SelectedOrganizationState.loading()) {
    initialize();
  }

  final String orgId;
  final OrganizationUseCase _organizationUseCase;
  final ConnectivityService _connectivity;
  SelectedOrganizationState? _lastStableState;

  Future<void> initialize() async {
    if (!await _connectivity.isConnected) {
      state = const SelectedOrganizationState.noConnectionOnInit();
      return;
    }
    state = const SelectedOrganizationState.loading();
    try {
      final organization = await _organizationUseCase.getOrganizationById(orgId);
      if (organization == null) {
        state = const SelectedOrganizationState.failure('Organization not found');
        return;
      }
      state = SelectedOrganizationState.success(organization);
      _lastStableState = state;
    } catch (e) {
      state = SelectedOrganizationState.failure(e.toString());
    }
  }

  void dismissOfflineAction() {
    state = _lastStableState ?? const SelectedOrganizationState.loading();
  }
}

final selectedOrganizationViewModelProvider = StateNotifierProvider.family<
    SelectedOrganizationViewModel, SelectedOrganizationState, String>(
  (ref, orgId) => SelectedOrganizationViewModel(orgId),
);
