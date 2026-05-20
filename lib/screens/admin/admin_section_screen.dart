import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/app_data.dart';
import '../../widgets/common_widgets.dart';
import '../../screens/admin/generic_panel.dart';

class AdminSectionScreen extends StatelessWidget {
  final String panelKey;

  const AdminSectionScreen({super.key, required this.panelKey});

  String get panelTitle {
    return {
          'students': 'Student Management',
          'faculty': 'Teacher Management',
          'courses': 'Course Management',
          'attendance': 'Attendance',
          'exams': 'Exams & Results',
          'results': 'Results',
          'notices': 'Notices',
          'fees': 'Fee Management',
          'settings': 'System Settings',
        }[panelKey] ??
        'Admin Section';
  }

  String get panelSubtitle {
    return {
          'students':
              'View and manage student records, enrollment, and status.',
          'faculty': 'Manage faculty profiles, departments, and access rights.',
          'courses': 'Update course offerings, assignments, and schedules.',
          'attendance': 'Review attendance summaries and daily records.',
          'exams': 'Monitor upcoming exam schedules and grading progress.',
          'results': 'Publish and review student results and transcripts.',
          'notices': 'Create and manage campus-wide notices and announcements.',
          'fees': 'Track fee collections, dues, and financial status.',
          'settings': 'Update administrative settings and system preferences.',
        }[panelKey] ??
        'Manage the selected admin panel.';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PanelHeader(
              title: panelTitle,
              subtitle: panelSubtitle,
              actions: [
                QuickButton(
                  label: 'Refresh',
                  icon: Icons.refresh,
                  onTap: () => showToast(context, 'Panel refreshed'),
                ),
              ],
            ),
            _buildContent(context),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    switch (panelKey) {
      case 'students':
        return _buildStudentPanel();
      case 'faculty':
        return _buildFacultyPanel();
      case 'courses':
        return _buildCoursePanel();
      case 'attendance':
        return _buildAttendancePanel();
      case 'exams':
        return _buildExamsPanel();
      case 'results':
        return _buildResultsPanel();
      case 'notices':
        return _buildNoticesPanel();
      case 'fees':
        return _buildFeesPanel();
      case 'settings':
        return _buildSettingsPanel(context);
      default:
        return GenericPanel(panelKey: panelKey);
    }
  }

  Widget _buildStudentPanel() {
    return TableCard(
      title: 'Student Records',
      icon: Icons.people,
      child: DataTable(
        headingTextStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.navyDark,
        ),
        columns: const [
          DataColumn(label: Text('ID')),
          DataColumn(label: Text('Name')),
          DataColumn(label: Text('Department')),
          DataColumn(label: Text('Semester')),
          DataColumn(label: Text('Status')),
        ],
        rows: students
            .map(
              (student) => DataRow(
                cells: [
                  DataCell(Text(student.id)),
                  DataCell(Text(student.name)),
                  DataCell(Text(student.department)),
                  DataCell(Text(student.semester)),
                  DataCell(StatusBadge(status: student.status)),
                ],
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildFacultyPanel() {
    return TableCard(
      title: 'Faculty Directory',
      icon: Icons.school,
      child: DataTable(
        headingTextStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.navyDark,
        ),
        columns: const [
          DataColumn(label: Text('Name')),
          DataColumn(label: Text('Department')),
          DataColumn(label: Text('Email')),
          DataColumn(label: Text('Status')),
        ],
        rows: facultyMembers
            .map(
              (member) => DataRow(
                cells: [
                  DataCell(Text(member.name)),
                  DataCell(Text(member.department)),
                  DataCell(Text(member.email)),
                  DataCell(StatusBadge(status: member.status)),
                ],
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildCoursePanel() {
    return Column(
      children: [
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: courseCatalog
              .map(
                (course) => Container(
                  width: 280,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey.shade200),
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromRGBO(0, 0, 0, 0.03),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.code,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: AppColors.navyDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        course.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Instructor: ${course.instructor}',
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Enrolled: ${course.enrolled}',
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: course.status == 'Open'
                                ? AppColors.badgeActiveBg
                                : AppColors.badgePendingBg,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            course.status,
                            style: TextStyle(
                              fontSize: 12,
                              color: course.status == 'Open'
                                  ? AppColors.badgeActiveText
                                  : AppColors.badgePendingText,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildAttendancePanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: attendanceSummaries
              .map(
                (summary) => Container(
                  width: 240,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromRGBO(0, 0, 0, 0.03),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        summary.section,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.navyDark,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Present: ${summary.present}',
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                      Text(
                        'Absent: ${summary.absent}',
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        summary.percent,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.indigo,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
        TableCard(
          title: 'Attendance Records',
          icon: Icons.calendar_today,
          child: DataTable(
            headingTextStyle: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.navyDark,
            ),
            columns: const [
              DataColumn(label: Text('Section')),
              DataColumn(label: Text('Present')),
              DataColumn(label: Text('Absent')),
              DataColumn(label: Text('Rate')),
            ],
            rows: attendanceSummaries
                .map(
                  (summary) => DataRow(
                    cells: [
                      DataCell(Text(summary.section)),
                      DataCell(Text(summary.present.toString())),
                      DataCell(Text(summary.absent.toString())),
                      DataCell(Text(summary.percent)),
                    ],
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildExamsPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: examSchedule
              .map(
                (exam) => Container(
                  width: 280,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exam.subject,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.navyDark,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Date: ${exam.date}',
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                      Text(
                        'Time: ${exam.time}',
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                      Text(
                        'Venue: ${exam.venue}',
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 10),
                      StatusBadge(status: exam.status),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildResultsPanel() {
    return TableCard(
      title: 'Student Results',
      icon: Icons.workspace_premium,
      child: DataTable(
        headingTextStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.navyDark,
        ),
        columns: const [
          DataColumn(label: Text('Student')),
          DataColumn(label: Text('Subject')),
          DataColumn(label: Text('Grade')),
          DataColumn(label: Text('Status')),
        ],
        rows: results
            .map(
              (record) => DataRow(
                cells: [
                  DataCell(Text(record.student)),
                  DataCell(Text(record.subject)),
                  DataCell(Text(record.grade)),
                  DataCell(StatusBadge(status: record.status)),
                ],
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildNoticesPanel() {
    if (noticeItems.isEmpty) {
      return const Padding(
        padding: EdgeInsets.only(top: 24),
        child: Text(
          'No notices available yet.',
          style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
      );
    }
    return Column(
      children: noticeItems
          .map(
            (notice) => Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notice.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navyDark,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    notice.description,
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    notice.date,
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildFeesPanel() {
    return Column(
      children: [
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _buildSummaryCard('Total Due', 'Rs 350,000', AppColors.orange),
            _buildSummaryCard('Collected', 'Rs 1.9M', AppColors.green),
            _buildSummaryCard('Pending', 'Rs 65,000', AppColors.red),
          ],
        ),
        const SizedBox(height: 20),
        TableCard(
          title: 'Fee Transactions',
          icon: Icons.payment,
          child: DataTable(
            headingTextStyle: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.navyDark,
            ),
            columns: const [
              DataColumn(label: Text('Student')),
              DataColumn(label: Text('Due')),
              DataColumn(label: Text('Paid')),
              DataColumn(label: Text('Status')),
            ],
            rows: feeRecords
                .map(
                  (fee) => DataRow(
                    cells: [
                      DataCell(Text(fee.student)),
                      DataCell(Text(fee.due)),
                      DataCell(Text(fee.paid)),
                      DataCell(StatusBadge(status: fee.status)),
                    ],
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsPanel(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TableCard(
          title: 'System Preferences',
          icon: Icons.settings,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Enable notifications'),
                  subtitle: const Text(
                    'Receive system announcements and alerts.',
                  ),
                  value: true,
                  onChanged: (_) =>
                      showToast(context, 'Notification setting updated'),
                ),
                const Divider(),
                SwitchListTile(
                  title: const Text('Auto-update dashboard'),
                  subtitle: const Text(
                    'Refresh analytics and reports automatically.',
                  ),
                  value: false,
                  onChanged: (_) =>
                      showToast(context, 'Auto-update setting updated'),
                ),
                const Divider(),
                SwitchListTile(
                  title: const Text('Enable dark mode'),
                  subtitle: const Text('Toggle the dashboard color scheme.'),
                  value: true,
                  onChanged: (_) =>
                      showToast(context, 'Theme preference updated'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        TableCard(
          title: 'Quick Actions',
          icon: Icons.flash_on,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                QuickButton(
                  label: 'Export audit log',
                  icon: Icons.download,
                  onTap: () => showToast(context, 'Export started'),
                ),
                QuickButton(
                  label: 'Publish notice',
                  icon: Icons.notifications,
                  onTap: () => showToast(context, 'Notice created'),
                ),
                QuickButton(
                  label: 'Sync all systems',
                  icon: Icons.sync,
                  onTap: () => showToast(context, 'System syncing...'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(String title, String value, Color color) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withAlpha((0.15 * 255).round())),
        boxShadow: [
          BoxShadow(
            color: const Color.fromRGBO(0, 0, 0, 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
