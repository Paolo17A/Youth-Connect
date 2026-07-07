import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/colors.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    this.onBranchTap,
  });

  final int currentIndex;
  final void Function(int index)? onBranchTap;

  static const _paths = [
    AppRoutes.assessment,
    AppRoutes.home,
    AppRoutes.organizations,
    AppRoutes.profile,
  ];

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedFontSize: 0,
        onTap: (index) {
          if (index == currentIndex) return;
          if (onBranchTap != null) {
            onBranchTap!(index);
          } else {
            context.go(_paths[index]);
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: _buildIcon(Icons.paste, currentIndex == 0),
            backgroundColor: AppColors.bottomNavBackground,
            label: 'Self-Assessment',
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(Icons.home, currentIndex == 1),
            backgroundColor: AppColors.bottomNavBackground,
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(Icons.people, currentIndex == 2),
            backgroundColor: AppColors.bottomNavBackground,
            label: 'Organizations',
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(Icons.person, currentIndex == 3),
            backgroundColor: AppColors.bottomNavBackground,
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildIcon(IconData iconData, bool isSelected) {
    return isSelected
        ? Transform.scale(scale: 1.35, child: Icon(iconData, size: 32))
        : Icon(iconData, size: 32);
  }
}
