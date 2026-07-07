import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ywda/core/theme/colors.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/utils/toast_util.dart';
import 'package:ywda/features/organizations/domain/entities/organization.dart';
import 'package:ywda/features/organizations/presentation/viewmodels/selected_organization_state.dart';
import 'package:ywda/features/organizations/presentation/viewmodels/selected_organization_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/no_internet_view.dart';

class SelectedOrganizationPage extends HookConsumerWidget {
  const SelectedOrganizationPage({super.key, required this.orgId});

  final String orgId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(selectedOrganizationViewModelProvider(orgId));

    ref.listen<SelectedOrganizationState>(
      selectedOrganizationViewModelProvider(orgId),
      (previous, next) {
        if (next is SelectedOrganizationNoConnectionOnAction) {
          showOfflineToast();
          ref
              .read(selectedOrganizationViewModelProvider(orgId).notifier)
              .dismissOfflineAction();
        }
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          state is SelectedOrganizationSuccess ? state.organization.name : '',
          style: AppTextStyles.appBarTitle,
        ),
      ),
      body: _buildBody(context, state, () => ref
          .read(selectedOrganizationViewModelProvider(orgId).notifier)
          .initialize()),
    );
  }

  Widget _buildBody(
    BuildContext context,
    SelectedOrganizationState state,
    Future<void> Function() onRetry,
  ) {
    if (state is SelectedOrganizationLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state is SelectedOrganizationNoConnectionOnInit) {
      return NoInternetView(onRetry: onRetry);
    }
    if (state is SelectedOrganizationFailure) {
      return Center(child: Text(state.message));
    }
    if (state is SelectedOrganizationSuccess) {
      return _OrganizationDetail(organization: state.organization);
    }
    return const SizedBox.shrink();
  }
}

class _OrganizationDetail extends StatelessWidget {
  const _OrganizationDetail({required this.organization});

  final Organization organization;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 180,
            child: Stack(
              children: [
                _buildCover(organization.coverURL),
                Positioned(
                  top: 80,
                  left: 10,
                  child: SizedBox(
                    width: 100,
                    height: 100,
                    child: ClipRRect(
                      borderRadius: BorderRadiusDirectional.circular(90),
                      child: _buildLogo(organization.logoURL),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(organization.name, style: AppTextStyles.navyBold18),
          ),
          Divider(
            thickness: 2,
            indent: 20,
            endIndent: 20,
            color: AppColors.black.withValues(alpha: 0.2),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text('DETAILS', style: AppTextStyles.bodyBlackBold16),
                ),
                _detailRow(
                  GestureDetector(
                    onTap: organization.socMed.isNotEmpty
                        ? () => _launchUrl(organization.socMed)
                        : null,
                    child: Text(
                      organization.socMed.isNotEmpty
                          ? organization.socMed
                          : 'N/A',
                      overflow: TextOverflow.clip,
                      style: AppTextStyles.bodyBlackMedium16.withStyle(
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
                _detailRow(
                  Text(
                    'Contact Details: ${organization.contactDetails.isNotEmpty ? organization.contactDetails : 'N/A'}',
                    overflow: TextOverflow.clip,
                    style: AppTextStyles.bodyBlackMedium16,
                  ),
                ),
              ],
            ),
          ),
          Divider(
            thickness: 2,
            indent: 20,
            endIndent: 20,
            color: AppColors.black.withValues(alpha: 0.2),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              organization.intro,
              softWrap: true,
              textAlign: TextAlign.justify,
              style: AppTextStyles.bodyBlackMedium16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCover(String coverPath) {
    if (coverPath.isEmpty) {
      return Container(
        height: 160,
        color: AppColors.white,
        child: Center(
          child: Text(
            'NO COVER PHOTO AVAILABLE',
            style: AppTextStyles.bodyBlackBold16,
          ),
        ),
      );
    }
    return Container(
      width: double.infinity,
      height: 160,
      color: AppColors.white,
      child: Image.asset(coverPath, fit: BoxFit.cover),
    );
  }

  Widget _buildLogo(String logoPath) {
    if (logoPath.isEmpty) {
      return Container(
        color: AppColors.white,
        child: Center(
          child: Text(
            'NO IMAGE AVAILABLE',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyBlackRegular14,
          ),
        ),
      );
    }
    return Image.asset(logoPath, fit: BoxFit.cover);
  }

  Widget _detailRow(Widget child) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Text('\u2022', style: AppTextStyles.bodyBlackBold16),
          const Gap(10),
          Expanded(child: child),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String urlString) async {
    final url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }
}
