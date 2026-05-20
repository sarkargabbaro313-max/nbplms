import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/app_data.dart';
import '../../widgets/common_widgets.dart';

class DashboardPanel extends StatelessWidget {
  const DashboardPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PanelHeader(
          title: 'Admin Dashboard',
          subtitle: 'Overview of all university operations',
          actions: [
            QuickButton(
              label: 'Export',
              icon: Icons.download,
              onTap: () => showToast(context, 'Report exported'),
            ),
            const SizedBox(width: 10),
            QuickButton(
              label: 'Refresh',
              icon: Icons.refresh,
              onTap: () => showToast(context, 'Refreshed'),
            ),
          ],
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 1200
                ? 4
                : constraints.maxWidth >= 900
                ? 3
                : constraints.maxWidth >= 600
                ? 2
                : 1;
            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: columns,
              childAspectRatio: 1.6,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: const [
                StatBox(
                  label: 'Total Students',
                  value: '4,827',
                  change: '↑ 5% this semester',
                ),
                StatBox(
                  label: 'Total Faculty',
                  value: '312',
                  change: '↑ 2 new this month',
                ),
                StatBox(
                  label: 'Active Courses',
                  value: '148',
                  change: '↑ 8 added',
                ),
                StatBox(
                  label: 'Fee Collected',
                  value: 'Rs 2.4M',
                  change: '↑ 12% vs last month',
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 20),
        TableCard(
          title: 'Recent Activity',
          icon: Icons.access_time,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 720,
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recentActivity.length,
                separatorBuilder: (_, __) =>
                    const Divider(height: 1, color: Color(0xFFF8F9FA)),
                itemBuilder: (_, i) {
                  final item = recentActivity[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(
                            item.user,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: Text(
                            item.action,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            item.module,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            item.time,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                        StatusBadge(status: item.status),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
