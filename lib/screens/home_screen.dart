import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/app_data.dart';
import '../widgets/common_widgets.dart';
import '../widgets/admin_sidebar.dart';
import 'admin/dashboard_panel.dart';
import 'admin/students_panel.dart';
import 'admin/complaints_panel.dart';
import 'admin/fees_panel.dart';
import 'admin/settings_panel.dart';
import 'admin/generic_panel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _activePanel = 'dashboard';

  void _openAdminPanel(String panel) {
    setState(() => _activePanel = panel);
    _scaffoldKey.currentState?.openDrawer();
  }

  void _selectPanel(String panel) {
    setState(() => _activePanel = panel);
    Navigator.of(context).pop();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            _AdminPanelScreen(panelKey: panel, onPanelChange: _navigateToPanel),
      ),
    );
  }

  void _navigateToPanel(String panel) {
    setState(() => _activePanel = panel);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) =>
            _AdminPanelScreen(panelKey: panel, onPanelChange: _navigateToPanel),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.pageBackground,
      drawer: AdminSidebar(
        activePanel: _activePanel,
        onPanelSelected: _selectPanel,
        onLogout: () {
          Navigator.of(context).pop();
          showToast(context, 'Signed out successfully');
        },
      ),
      body: Column(
        children: [
          _buildNavbar(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHero(),
                  const SectionTitle(title: 'Student & Faculty Services'),
                  _buildServiceCards(),
                  const SizedBox(height: 8),
                  const SectionTitle(title: 'Admin Panel'),
                  _buildAdminCards(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavbar() {
    return Container(
      color: AppColors.primary,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        left: 16,
        right: 16,
        bottom: 0,
      ),
      child: SizedBox(
        height: 56,
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.school,
                color: Color(0xFF1565C0),
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'KIU LMS',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 17,
              ),
            ),
            const Spacer(),
            _navLink('Home'),
            _navLink('Tutorials'),
            _navLink('FAQs'),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () => _scaffoldKey.currentState?.openDrawer(),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFF4CAF50),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.view_sidebar,
                      size: 16,
                      color: Color(0xFF1565C0),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Admin Panel',
                      style: TextStyle(
                        color: Color(0xFF1565C0),
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navLink(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: GestureDetector(
        onTap: () => showToast(context, label),
        child: Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
      ),
    );
  }

  Widget _buildHero() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          Text(
            'Learning Management System',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.navyDark,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Access your academic portal, courses, and student services',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCards() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 1200
              ? 4
              : constraints.maxWidth >= 900
              ? 3
              : constraints.maxWidth >= 600
              ? 2
              : 1;
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              childAspectRatio: 1.0,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
            ),
            itemCount: serviceCards.length,
            itemBuilder: (_, i) {
              final card = serviceCards[i];
              return _ServiceCard(
                card: card,
                onTap: () => showToast(context, card.label),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildAdminCards() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 1200
            ? 4
            : constraints.maxWidth >= 900
            ? 3
            : constraints.maxWidth >= 600
            ? 2
            : 1;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            childAspectRatio: 1.1,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
          ),
          itemCount: adminStats.length,
          itemBuilder: (_, i) {
            final stat = adminStats[i];
            return _AdminStatCard(
              stat: stat,
              onTap: () => _openAdminPanel(stat.panelKey),
            );
          },
        );
      },
    );
  }
}

// ─── Service Card ──────────────────────────────────────────────────────────────

class _ServiceCard extends StatefulWidget {
  final ServiceCard card;
  final VoidCallback onTap;

  const _ServiceCard({required this.card, required this.onTap});

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, _hovered ? 0.12 : 0.05),
                blurRadius: _hovered ? 16 : 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: widget.card.color,
                  shape: BoxShape.circle,
                ),
                child: Icon(widget.card.icon, color: Colors.white, size: 26),
              ),
              const SizedBox(height: 12),
              Text(
                widget.card.label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Admin Stat Card ───────────────────────────────────────────────────────────

class _AdminStatCard extends StatefulWidget {
  final AdminStat stat;
  final VoidCallback onTap;

  const _AdminStatCard({required this.stat, required this.onTap});

  @override
  State<_AdminStatCard> createState() => _AdminStatCardState();
}

class _AdminStatCardState extends State<_AdminStatCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.translationValues(0, _hovered ? -3 : 0, 0),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border(top: BorderSide(color: widget.stat.color, width: 3)),
            boxShadow: [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, _hovered ? 0.1 : 0.05),
                blurRadius: _hovered ? 14 : 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: widget.stat.color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      widget.stat.icon,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.stat.title,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          widget.stat.subtitle,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                widget.stat.value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navyDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Admin Panel Screen ────────────────────────────────────────────────────────

class _AdminPanelScreen extends StatefulWidget {
  final String panelKey;
  final ValueChanged<String> onPanelChange;

  const _AdminPanelScreen({
    required this.panelKey,
    required this.onPanelChange,
  });

  @override
  State<_AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<_AdminPanelScreen> {
  late String _activePanel;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _activePanel = widget.panelKey;
  }

  void _switchPanel(String panel) {
    setState(() => _activePanel = panel);
    if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
      _scaffoldKey.currentState?.closeDrawer();
    }
  }

  Widget _buildPanel() {
    switch (_activePanel) {
      case 'dashboard':
      case 'analytics':
        return const DashboardPanel();
      case 'students':
      case 'faculty':
      case 'admins':
        return const StudentsPanel();
      case 'complaints':
        return const ComplaintsPanel();
      case 'fees':
      case 'challan':
        return const FeesPanel();
      case 'settings':
        return const SettingsPanel();
      default:
        return GenericPanel(panelKey: _activePanel);
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 900;
        return Scaffold(
          key: _scaffoldKey,
          backgroundColor: AppColors.pageBackground,
          drawer: isDesktop
              ? null
              : AdminSidebar(
                  activePanel: _activePanel,
                  onPanelSelected: _switchPanel,
                  onLogout: () {
                    if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
                      _scaffoldKey.currentState?.closeDrawer();
                    }
                    Navigator.of(context).pop();
                    showToast(context, 'Signed out successfully');
                  },
                ),
          appBar: AppBar(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            title: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.school,
                    color: Color(0xFF1565C0),
                    size: 16,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'KIU LMS — Admin',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),
              ],
            ),
            actions: [
              if (!isDesktop)
                Builder(
                  builder: (ctx) => TextButton.icon(
                    onPressed: () => Scaffold.of(ctx).openDrawer(),
                    icon: const Icon(Icons.menu, color: Colors.white, size: 20),
                    label: const Text(
                      'Menu',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ),
                ),
              if (!isDesktop) const SizedBox(width: 8),
            ],
          ),
          body: isDesktop
              ? Row(
                  children: [
                    AdminSidebar(
                      activePanel: _activePanel,
                      onPanelSelected: _switchPanel,
                      onLogout: () {
                        showToast(context, 'Signed out successfully');
                        Navigator.of(context).pop();
                      },
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(24),
                        child: _buildPanel(),
                      ),
                    ),
                  ],
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: _buildPanel(),
                ),
        );
      },
    );
  }
}
