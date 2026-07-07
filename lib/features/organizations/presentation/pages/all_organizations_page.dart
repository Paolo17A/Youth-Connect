import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/utils/offline_toast_util.dart';
import 'package:ywda/features/organizations/domain/entities/organization.dart';
import 'package:ywda/features/organizations/presentation/viewmodels/all_organizations_state.dart';
import 'package:ywda/features/organizations/presentation/viewmodels/all_organizations_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_text_field.dart';
import 'package:ywda/features/shared/presentation/widgets/no_internet_view.dart';

class AllOrganizationsPage extends HookConsumerWidget {
  const AllOrganizationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchController = useTextEditingController();
    final vm = ref.read(allOrganizationsViewModelProvider.notifier);
    final state = ref.watch(allOrganizationsViewModelProvider);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        vm.initialize();
      });
      return null;
    }, const []);

    useEffect(() {
      void listener() => vm.filter(searchController.text);
      searchController.addListener(listener);
      return () => searchController.removeListener(listener);
    }, [searchController]);

    ref.listen<AllOrganizationsState>(allOrganizationsViewModelProvider,
        (previous, next) {
      if (next is AllOrganizationsNoConnectionOnAction) {
        showOfflineToast();
        vm.dismissOfflineAction();
      }
    });

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        context.go(AppRoutes.home);
      },
      child: Scaffold(
        appBar: AppBar(elevation: 0),
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SafeArea(
            child: _buildBody(context, state, searchController, vm.initialize),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    AllOrganizationsState state,
    TextEditingController searchController,
    Future<void> Function() onRetry,
  ) {
    if (state is AllOrganizationsLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state is AllOrganizationsNoConnectionOnInit) {
      return NoInternetView(onRetry: onRetry);
    }
    if (state is AllOrganizationsFailure) {
      return Center(child: Text(state.message));
    }
    if (state is AllOrganizationsSuccess) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: CustomTextField(
              label: 'Search',
              controller: searchController,
              keyboardType: TextInputType.name,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: state.filtered.length,
              itemBuilder: (context, index) =>
                  _OrganizationListItem(organization: state.filtered[index]),
            ),
          ),
        ],
      );
    }
    return const SizedBox.shrink();
  }
}

class _OrganizationListItem extends StatelessWidget {
  const _OrganizationListItem({required this.organization});

  final Organization organization;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Stack(
        children: [
          Row(
            children: [
              SizedBox(
                height: 100,
                width: MediaQuery.of(context).size.width * 0.15,
              ),
              SizedBox(
                height: 60,
                width: MediaQuery.of(context).size.width * 0.83,
                child: ElevatedButton(
                  onPressed: () => context.push(
                    AppRoutes.organizationDetail(organization.id),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 32),
                    child: Text(
                      organization.name,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.primaryBlueBold16,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              SizedBox(
                height: 90,
                width: MediaQuery.of(context).size.width * 0.3,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: const CircleBorder(),
                  ),
                  onPressed: () => context.push(
                    AppRoutes.organizationDetail(organization.id),
                  ),
                  child: _buildLogo(organization.logoURL),
                ),
              ),
              SizedBox(
                height: 100,
                width: MediaQuery.of(context).size.width * 0.5,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLogo(String logoPath) {
    if (logoPath.isEmpty) {
      return Text(
        'NO IMAGE AVAILABLE',
        textAlign: TextAlign.center,
        style: AppTextStyles.bodyBlackRegular14,
      );
    }
    return ClipRRect(
      borderRadius: BorderRadiusDirectional.circular(45),
      child: Image.asset(logoPath, fit: BoxFit.cover),
    );
  }
}
