import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/app_data.dart';
import '../../widgets/common_widgets.dart';

class FeesPanel extends StatelessWidget {
  const FeesPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PanelHeader(
          title: 'Fee Management',
          subtitle: 'Track collections, dues, and challans',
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
                  label: 'Collected (May)',
                  value: 'Rs 2.4M',
                  change: '↑ 12%',
                ),
                StatBox(
                  label: 'Pending Dues',
                  value: 'Rs 480K',
                  change: '↑ 45 students',
                  changeColor: Color.fromARGB(255, 228, 25, 21),
                ),
                StatBox(
                  label: 'Challans Issued',
                  value: '1,204',
                  change: 'This semester',
                ),
                StatBox(
                  label: 'Unverified',
                  value: '12',
                  change: 'Need action',
                  changeColor: Color.fromARGB(197, 251, 138, 0),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 20),
        TableCard(
          title: 'Recent Transactions',
          icon: Icons.attach_money,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 760,
              child: Column(
                children: [
                  _buildHeader(),
                  ...transactions.map((t) => _buildRow(context, t)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F4F8))),
      ),
      child: Row(
        children: const [
          Flexible(
            fit: FlexFit.loose,
            flex: 1,
            child: Text(
              'CHALLAN #',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textMuted,
                letterSpacing: 0.5,
              ),
            ),
          ),
          Flexible(
            fit: FlexFit.loose,
            flex: 2,
            child: Text(
              'STUDENT',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textMuted,
                letterSpacing: 0.5,
              ),
            ),
          ),
          Flexible(
            fit: FlexFit.loose,
            flex: 2,
            child: Text(
              'AMOUNT',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textMuted,
                letterSpacing: 0.5,
              ),
            ),
          ),
          Flexible(
            fit: FlexFit.loose,
            flex: 2,
            child: Text(
              'DATE',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textMuted,
                letterSpacing: 0.5,
              ),
            ),
          ),
          Flexible(
            fit: FlexFit.loose,
            flex: 1,
            child: Text(
              'STATUS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textMuted,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(BuildContext context, Transaction t) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF8F9FA))),
      ),
      child: Row(
        children: [
          Flexible(
            fit: FlexFit.loose,
            flex: 1,
            child: Text(
              t.challan,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
                fontFamily: 'monospace',
              ),
            ),
          ),
          Flexible(
            fit: FlexFit.loose,
            flex: 2,
            child: Text(
              t.student,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Flexible(
            fit: FlexFit.loose,
            flex: 2,
            child: Text(
              t.amount,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.navyDark,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Flexible(
            fit: FlexFit.loose,
            flex: 2,
            child: Text(
              t.date,
              style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
            ),
          ),
          Flexible(
            fit: FlexFit.loose,
            flex: 1,
            child: StatusBadge(status: t.status),
          ),
        ],
      ),
    );
  }
}
