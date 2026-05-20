import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../widgets/common_widgets.dart';

class GenericPanel extends StatelessWidget {
  final String panelKey;

  const GenericPanel({super.key, required this.panelKey});

  String get _displayName {
    const names = {
      'courses': 'Courses',
      'exams': 'Exams',
      'results': 'Results',
      'attendance': 'Attendance',
      'challan': 'Challans',
      'analytics': 'Analytics',
      'admins': 'Admin Users',
      'admitcards': 'Admit Cards',
      'clearance': 'Fee Clearance',
      'alumni': 'Alumni Records',
      'logs': 'Audit Logs',
      'faculty': 'Faculty',
    };
    return names[panelKey] ?? panelKey[0].toUpperCase() + panelKey.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFFE8EAF6),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.dashboard_customize, size: 40, color: Color(0xFFC5CAE9)),
            ),
            const SizedBox(height: 20),
            Text(
              _displayName,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.navyDark),
            ),
            const SizedBox(height: 8),
            const Text(
              'This section is active and accessible.\nContent would load here in the full implementation.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            QuickButton(
              label: 'Back to Dashboard',
              icon: Icons.arrow_back,
              onTap: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
