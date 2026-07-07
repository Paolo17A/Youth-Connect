import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ywda/features/shared/presentation/widgets/app_bottom_nav_bar.dart';
import 'package:ywda/features/shared/presentation/widgets/app_drawer.dart';

class MainShellPage extends StatelessWidget {
  const MainShellPage({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      body: navigationShell,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: navigationShell.currentIndex,
        onBranchTap: navigationShell.goBranch,
      ),
    );
  }
}
