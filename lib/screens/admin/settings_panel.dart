import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../widgets/common_widgets.dart';

class SettingsPanel extends StatefulWidget {
  const SettingsPanel({super.key});

  @override
  State<SettingsPanel> createState() => _SettingsPanelState();
}

class _SettingsPanelState extends State<SettingsPanel> {
  bool _maintenanceMode = false;
  bool _selfRegistration = true;
  bool _emailNotifications = true;
  bool _auditLogging = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PanelHeader(
          title: 'System Settings',
          subtitle: 'Configure LMS-wide options',
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              const BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.05),
                blurRadius: 4,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: const [
                    Icon(Icons.settings, size: 18, color: AppColors.navyDark),
                    SizedBox(width: 8),
                    Text(
                      'General Configuration',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Color(0xFFF0F4F8)),
              _buildToggleRow(
                'Maintenance Mode',
                'Take the system offline for maintenance',
                _maintenanceMode,
                (v) {
                  setState(() => _maintenanceMode = v);
                  showToast(
                    context,
                    'Maintenance mode ${v ? "enabled" : "disabled"}',
                  );
                },
                warningColor: true,
              ),
              _buildToggleRow(
                'Student Self-Registration',
                'Allow new students to register themselves',
                _selfRegistration,
                (v) {
                  setState(() => _selfRegistration = v);
                  showToast(
                    context,
                    'Registration ${v ? "enabled" : "disabled"}',
                  );
                },
              ),
              _buildToggleRow(
                'Email Notifications',
                'Send automated email alerts to users',
                _emailNotifications,
                (v) {
                  setState(() => _emailNotifications = v);
                  showToast(
                    context,
                    'Notifications ${v ? "enabled" : "disabled"}',
                  );
                },
              ),
              _buildToggleRow(
                'Audit Logging',
                'Track all admin actions in a log',
                _auditLogging,
                (v) {
                  setState(() => _auditLogging = v);
                  showToast(
                    context,
                    'Audit logging ${v ? "enabled" : "disabled"}',
                  );
                },
                isLast: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _buildDangerZone(context),
      ],
    );
  }

  Widget _buildToggleRow(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged, {
    bool isLast = false,
    bool warningColor = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: Color(0xFFF0F4F8))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: warningColor && value
                        ? AppColors.red
                        : AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: warningColor ? AppColors.red : AppColors.indigo,
          ),
        ],
      ),
    );
  }

  Widget _buildDangerZone(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F8),
        border: Border.all(color: const Color(0xFFFFCDD2)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.warning_amber, color: AppColors.red, size: 18),
              SizedBox(width: 8),
              Text(
                'Danger Zone',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'These actions are irreversible. Proceed with caution.',
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _dangerButton(
                context,
                'Clear All Logs',
                'All audit logs will be permanently deleted',
              ),
              const SizedBox(width: 12),
              _dangerButton(
                context,
                'Reset System',
                'System will be restored to default settings',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dangerButton(BuildContext context, String label, String warning) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text(label),
            content: Text(warning),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  showToast(context, '$label — cancelled for safety');
                },
                child: const Text(
                  'Confirm',
                  style: TextStyle(color: AppColors.red),
                ),
              ),
            ],
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.red),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.red,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
