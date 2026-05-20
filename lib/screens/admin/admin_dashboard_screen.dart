import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../core/providers/auth_provider.dart';
import '../../widgets/admin_sidebar.dart';

class AdminDashboardScreen extends StatelessWidget {
  final Widget child;

  const AdminDashboardScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;
    final currentLocation = GoRouterState.of(context).uri.path;
    final activePanel = _panelKeyFromLocation(currentLocation);
    final adminName =
        Provider.of<AuthProvider>(context, listen: false).user?.displayName ??
        'Admin';

    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      appBar: isMobile
          ? AppBar(
              elevation: 0,
              backgroundColor: AppColors.navyDark,
              title: const Text('LMS Admin Panel'),
              actions: [
                IconButton(
                  onPressed: () => _logout(context),
                  icon: const Icon(Icons.logout),
                ),
              ],
            )
          : null,
      drawer: isMobile
          ? Drawer(
              child: AdminSidebar(
                activePanel: activePanel,
                onPanelSelected: (panelKey) =>
                    _navigateToPanel(context, panelKey),
                onLogout: () => _logout(context),
              ),
            )
          : null,
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!isMobile)
              SizedBox(
                width: screenWidth >= 1200 ? 260 : 220,
                child: AdminSidebar(
                  activePanel: activePanel,
                  onPanelSelected: (panelKey) =>
                      _navigateToPanel(context, panelKey),
                  onLogout: () => _logout(context),
                ),
              ),
            Expanded(
              child: Column(
                children: [
                  if (!isMobile) _buildHeader(context, adminName),
                  Expanded(
                    child: Container(
                      color: AppColors.pageBackground,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: child,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String adminName) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: AppColors.cardBackground,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome back,',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  adminName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.navyDark,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: const [
              Icon(Icons.circle, size: 10, color: Colors.green),
              SizedBox(width: 8),
              Text(
                'Admin Online',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _panelKeyFromLocation(String location) {
    final segments = Uri.parse(location).pathSegments;
    if (segments.length < 2) {
      return 'dashboard';
    }
    return segments.length == 2 ? segments[1] : segments[1];
  }

  void _navigateToPanel(BuildContext context, String panelKey) {
    final route = panelKey == 'dashboard'
        ? '/admin-dashboard'
        : '/admin-dashboard/$panelKey';
    final currentLocation = GoRouterState.of(context).uri.path;
    if (currentLocation == route) {
      if (MediaQuery.of(context).size.width < 900) {
        Navigator.of(context).maybePop();
      }
      return;
    }
    GoRouter.of(context).go(route);
    if (MediaQuery.of(context).size.width < 900) {
      Navigator.of(context).maybePop();
    }
  }

  void _logout(BuildContext context) {
    Provider.of<AuthProvider>(context, listen: false).signOut();
    GoRouter.of(context).go('/');
  }
}
