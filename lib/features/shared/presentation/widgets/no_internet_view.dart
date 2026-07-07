import 'package:flutter/material.dart';
import 'package:ywda/core/theme/colors.dart';
import 'package:ywda/core/theme/styles.dart';

class NoInternetView extends StatelessWidget {
  const NoInternetView({super.key, required this.onRetry});

  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRetry,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.3),
          const Icon(Icons.wifi_off, size: 64, color: AppColors.primaryDark),
          const SizedBox(height: 16),
          Text(
            'No internet connection',
            textAlign: TextAlign.center,
            style: AppTextStyles.navyBold18,
          ),
          const SizedBox(height: 8),
          Text(
            'Pull down to retry',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyBlackRegular14,
          ),
        ],
      ),
    );
  }
}
