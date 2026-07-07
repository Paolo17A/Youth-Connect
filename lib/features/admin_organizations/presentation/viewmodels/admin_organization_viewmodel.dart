import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/di/injection.dart';
import 'package:ywda/features/admin_organizations/domain/entities/admin_organization.dart';
import 'package:ywda/features/admin_organizations/domain/usecases/admin_organization_usecase.dart';

class AdminOrganizationViewModel {
  AdminOrganizationViewModel(this._useCase);

  final AdminOrganizationUseCase _useCase;

  Future<List<AdminOrganization>> getAllNetworkOrganizations() =>
      _useCase.getAllNetworkOrganizations();
}

final adminOrganizationViewModelProvider = Provider<AdminOrganizationViewModel>(
  (ref) => AdminOrganizationViewModel(getIt<AdminOrganizationUseCase>()),
);
