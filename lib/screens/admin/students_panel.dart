import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/app_data.dart';
import '../../widgets/common_widgets.dart';

class StudentsPanel extends StatelessWidget {
  const StudentsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PanelHeader(
          title: 'Student Management',
          subtitle: 'View, add, and manage all enrolled students',
          actions: [
            QuickButton(
              label: 'Add Student',
              icon: Icons.add,
              onTap: () => showToast(context, 'Add student form opened'),
            ),
          ],
        ),
        TableCard(
          title: 'All Students',
          icon: Icons.people,
          child: Column(
            children: [
              _buildTableHeader(),
              ...students.map((s) => _buildStudentRow(context, s)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F4F8))),
      ),
      child: Row(
        children: const [
          Expanded(flex: 2, child: Text('ID', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textMuted, letterSpacing: 0.5))),
          Expanded(flex: 2, child: Text('NAME', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textMuted, letterSpacing: 0.5))),
          Expanded(flex: 2, child: Text('DEPARTMENT', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textMuted, letterSpacing: 0.5))),
          Expanded(flex: 1, child: Text('SEMESTER', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textMuted, letterSpacing: 0.5))),
          Expanded(flex: 1, child: Text('STATUS', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textMuted, letterSpacing: 0.5))),
          SizedBox(width: 60, child: Text('ACTION', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textMuted, letterSpacing: 0.5))),
        ],
      ),
    );
  }

  Widget _buildStudentRow(BuildContext context, Student student) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF8F9FA))),
      ),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(student.id, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary))),
          Expanded(flex: 2, child: Text(student.name, style: const TextStyle(fontSize: 13, color: AppColors.textPrimary, fontWeight: FontWeight.w500))),
          Expanded(flex: 2, child: Text(student.department, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary))),
          Expanded(flex: 1, child: Text(student.semester, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary))),
          Expanded(flex: 1, child: StatusBadge(status: student.status)),
          SizedBox(
            width: 60,
            child: GestureDetector(
              onTap: () => showToast(context, 'Viewing ${student.name}'),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8EAF6),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text('View', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.indigo)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
