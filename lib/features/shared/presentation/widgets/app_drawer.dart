import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/colors.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/session/session_viewmodel.dart';

class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Drawer(
      backgroundColor: AppColors.scaffoldBackground,
      child: Column(
        children: [
          Flexible(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const Gap(20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: ListTile(
                    leading:
                        const Icon(Icons.home, color: AppColors.primaryDark),
                    title: Text('Home', style: AppTextStyles.navySemiBold16),
                    onTap: () {
                      Navigator.pop(context);
                      context.go(AppRoutes.home);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: ListTile(
                    leading:
                        const Icon(Icons.help, color: AppColors.primaryDark),
                    title: Text('FAQs', style: AppTextStyles.navySemiBold16),
                    onTap: () {
                      Navigator.pop(context);
                      context.push(AppRoutes.faqs);
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.primaryDark,
                borderRadius: BorderRadius.circular(50),
              ),
              child: ListTile(
                leading: const Icon(Icons.logout),
                title: Text('Log Out', style: AppTextStyles.primaryWhiteBold20),
                onTap: () async {
                  await ref
                      .read(sessionViewModelProvider.notifier)
                      .clearSession();
                  if (context.mounted) {
                    context.go(AppRoutes.login);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
