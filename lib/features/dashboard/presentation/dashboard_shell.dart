import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/app_colors.dart';

class DashboardShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const DashboardShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        backgroundColor: Theme.of(context).cardTheme.color,
        indicatorColor: AppColors.primary.withOpacity(0.15),
        destinations: const [
          NavigationDestination(
            icon: Icon(FontAwesomeIcons.house),
            selectedIcon: Icon(FontAwesomeIcons.house, color: AppColors.primary),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(FontAwesomeIcons.fileLines),
            selectedIcon: Icon(FontAwesomeIcons.fileLines, color: AppColors.primary),
            label: 'Resume',
          ),
          NavigationDestination(
            icon: Icon(FontAwesomeIcons.solidMessage), // representing practice
            selectedIcon: Icon(FontAwesomeIcons.solidMessage, color: AppColors.primary),
            label: 'Practice',
          ),
          NavigationDestination(
            icon: Icon(FontAwesomeIcons.briefcase),
            selectedIcon: Icon(FontAwesomeIcons.briefcase, color: AppColors.primary),
            label: 'Jobs',
          ),
          NavigationDestination(
            icon: Icon(FontAwesomeIcons.user),
            selectedIcon: Icon(FontAwesomeIcons.user, color: AppColors.primary),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
