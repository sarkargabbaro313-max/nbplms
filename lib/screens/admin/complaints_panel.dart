import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/app_data.dart';
import '../../widgets/common_widgets.dart';

class ComplaintsPanel extends StatefulWidget {
  const ComplaintsPanel({super.key});

  @override
  State<ComplaintsPanel> createState() => _ComplaintsPanelState();
}

class _ComplaintsPanelState extends State<ComplaintsPanel> {
  late List<Complaint> _complaints;

  @override
  void initState() {
    super.initState();
    _complaints = List.from(complaints);
  }

  void _resolveComplaint(String ticket) {
    setState(() {
      final idx = _complaints.indexWhere((c) => c.ticket == ticket);
      if (idx != -1) {
        final c = _complaints[idx];
        _complaints[idx] = Complaint(
          ticket: c.ticket,
          student: c.student,
          subject: c.subject,
          date: c.date,
          status: 'Resolved',
        );
      }
    });
    showToast(context, 'Complaint $ticket resolved');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PanelHeader(
          title: 'Complaint Management',
          subtitle: 'Track and resolve student complaints',
        ),
        TableCard(
          title: 'All Complaints',
          icon: Icons.feedback,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 760,
              child: Column(
                children: [
                  _buildHeader(),
                  ..._complaints.map((c) => _buildRow(c)),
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
              'TICKET',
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
              'SUBJECT',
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
                color: Color.fromARGB(255, 41, 132, 177),
                letterSpacing: 0.5,
              ),
            ),
          ),
          SizedBox(
            width: 80,
            child: Text(
              'ACTION',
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

  Widget _buildRow(Complaint c) {
    final isResolved = c.status == 'Resolved';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color.fromARGB(255, 99, 152, 206)),
        ),
      ),
      child: Row(
        children: [
          Flexible(
            fit: FlexFit.loose,
            flex: 1,
            child: Text(
              c.ticket,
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
              c.student,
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
              c.subject,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Flexible(
            fit: FlexFit.loose,
            flex: 2,
            child: Text(
              c.date,
              style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
            ),
          ),
          Flexible(
            fit: FlexFit.loose,
            flex: 1,
            child: StatusBadge(status: c.status),
          ),
          SizedBox(
            width: 80,
            child: GestureDetector(
              onTap: isResolved ? null : () => _resolveComplaint(c.ticket),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isResolved
                      ? const Color(0xFFF0F4F8)
                      : const Color(0xFFE8EAF6),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  isResolved ? 'View' : 'Resolve',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isResolved ? AppColors.textMuted : AppColors.indigo,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
