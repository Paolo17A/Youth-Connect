import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/core/network/connectivity_service.dart';
import 'package:ywda/features/organizations/domain/usecases/organization_usecase.dart';
import 'package:ywda/features/organizations/presentation/viewmodels/all_organizations_state.dart';

class AllOrganizationsViewModel extends StateNotifier<AllOrganizationsState> {
  AllOrganizationsViewModel()
      : _organizationUseCase = getIt<OrganizationUseCase>(),
        _connectivity = getIt<ConnectivityService>(),
        super(const AllOrganizationsState.loading());

  final OrganizationUseCase _organizationUseCase;
  final ConnectivityService _connectivity;
  AllOrganizationsState? _lastStableState;

  Future<void> initialize() async {
    if (!await _connectivity.isConnected) {
      state = const AllOrganizationsState.noConnectionOnInit();
      return;
    }
    state = const AllOrganizationsState.loading();
    try {
      final organizations = await _organizationUseCase.getAllOrganizations();
      state = AllOrganizationsState.success(
        organizations: organizations,
        filtered: organizations,
      );
      _lastStableState = state;
    } catch (e) {
      state = AllOrganizationsState.failure(e.toString());
    }
  }

  void filter(String query) {
    final current = state;
    if (current is! AllOrganizationsSuccess) {
      return;
    }
    final normalized = query.toLowerCase().trim();
    final filtered = current.organizations
        .where((org) => org.name.toLowerCase().trim().contains(normalized))
        .toList();
    state = current.copyWith(filtered: filtered);
    _lastStableState = state;
  }

  Future<void> retryAction(Future<void> Function() action) async {
    if (!await _connectivity.isConnected) {
      state = const AllOrganizationsState.noConnectionOnAction();
      return;
    }
    await action();
  }

  void dismissOfflineAction() {
    state = _lastStableState ?? const AllOrganizationsState.loading();
  }
}

final allOrganizationsViewModelProvider =
    StateNotifierProvider<AllOrganizationsViewModel, AllOrganizationsState>(
  (_) => AllOrganizationsViewModel(),
);
