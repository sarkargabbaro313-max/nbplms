import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/app_data.dart';

class AdminSidebar extends StatefulWidget {
  final String activePanel;
  final ValueChanged<String> onPanelSelected;
  final VoidCallback onLogout;

  const AdminSidebar({
    super.key,
    required this.activePanel,
    required this.onPanelSelected,
    required this.onLogout,
  });

  @override
  State<AdminSidebar> createState() => _AdminSidebarState();
}

class _AdminSidebarState extends State<AdminSidebar> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.of(context).size.width;
        final sidebarWidth = screenWidth >= 1200
            ? 260.0
            : screenWidth >= 900
            ? 240.0
            : 200.0;

        return Container(
          width: sidebarWidth,
          color: AppColors.sidebarBg,
          child: SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                // Make the sidebar content scroll when the available vertical space is limited.
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.zero,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ...sidebarSections.map(
                          (section) => _buildSection(section),
                        ),
                        const SizedBox(height: 12),
                        _buildLogoutItem(),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white12)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.sidebarActive,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              'SA',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: Color(0xFFC5CAE9),
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Super Admin',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFE8EAF6),
                  ),
                ),
                Text(
                  'admin@kiu.edu.pk',
                  style: TextStyle(fontSize: 11, color: Color(0xFF9FA8DA)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(SidebarSection section) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
          child: Text(
            section.title,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Color(0xFF7986CB),
              letterSpacing: 1.0,
            ),
          ),
        ),
        ...section.items.map((item) => _buildSidebarItem(item)),
      ],
    );
  }

  Widget _buildSidebarItem(SidebarItem item) {
    final bool isActive = widget.activePanel == item.panelKey;
    return GestureDetector(
      onTap: () => widget.onPanelSelected(item.panelKey),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.symmetric(vertical: 1),
        decoration: BoxDecoration(
          color: isActive ? const Color(0x1FFFFFFF) : Colors.transparent,
          border: Border(
            left: BorderSide(
              color: isActive ? const Color(0xFF5C6BC0) : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Icon(
                item.icon,
                size: 18,
                color: isActive ? Colors.white : const Color(0xFFC5CAE9),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  item.label,
                  style: TextStyle(
                    fontSize: 13,
                    color: isActive ? Colors.white : const Color(0xFFC5CAE9),
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
              if (item.badge != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    item.badge.toString(),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogoutItem() {
    return GestureDetector(
      onTap: widget.onLogout,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: const [
            Icon(Icons.logout, size: 18, color: Color(0xFFC5CAE9)),
            SizedBox(width: 10),
            Text(
              'Logout',
              style: TextStyle(fontSize: 13, color: Color(0xFFC5CAE9)),
            ),
          ],
        ),
      ),
    );
  }
}
