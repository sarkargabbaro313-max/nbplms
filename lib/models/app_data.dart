import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class ServiceCard {
  final String label;
  final IconData icon;
  final Color color;

  const ServiceCard({
    required this.label,
    required this.icon,
    required this.color,
  });
}

class AdminStat {
  final String title;
  final String subtitle;
  final String value;
  final Color color;
  final IconData icon;
  final String panelKey;

  const AdminStat({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.color,
    required this.icon,
    required this.panelKey,
  });
}

class SidebarItem {
  final String label;
  final IconData icon;
  final String panelKey;
  final int? badge;

  const SidebarItem({
    required this.label,
    required this.icon,
    required this.panelKey,
    this.badge,
  });
}

class SidebarSection {
  final String title;
  final List<SidebarItem> items;

  const SidebarSection({required this.title, required this.items});
}

class Student {
  final String id;
  final String name;
  final String department;
  final String semester;
  final String status;

  const Student({
    required this.id,
    required this.name,
    required this.department,
    required this.semester,
    required this.status,
  });
}

class Complaint {
  final String ticket;
  final String student;
  final String subject;
  final String date;
  final String status;

  const Complaint({
    required this.ticket,
    required this.student,
    required this.subject,
    required this.date,
    required this.status,
  });
}

class Transaction {
  final String challan;
  final String student;
  final String amount;
  final String date;
  final String status;

  const Transaction({
    required this.challan,
    required this.student,
    required this.amount,
    required this.date,
    required this.status,
  });
}

class FacultyMember {
  final String name;
  final String department;
  final String email;
  final String status;

  const FacultyMember({
    required this.name,
    required this.department,
    required this.email,
    required this.status,
  });
}

class CourseItem {
  final String code;
  final String title;
  final String instructor;
  final String enrolled;
  final String status;

  const CourseItem({
    required this.code,
    required this.title,
    required this.instructor,
    required this.enrolled,
    required this.status,
  });
}

class ExamSchedule {
  final String subject;
  final String date;
  final String time;
  final String venue;
  final String status;

  const ExamSchedule({
    required this.subject,
    required this.date,
    required this.time,
    required this.venue,
    required this.status,
  });
}

class NoticeItem {
  final String title;
  final String description;
  final String date;

  const NoticeItem({
    required this.title,
    required this.description,
    required this.date,
  });
}

class AttendanceSummary {
  final String section;
  final int present;
  final int absent;
  final String percent;

  const AttendanceSummary({
    required this.section,
    required this.present,
    required this.absent,
    required this.percent,
  });
}

class ResultRecord {
  final String student;
  final String subject;
  final String grade;
  final String status;

  const ResultRecord({
    required this.student,
    required this.subject,
    required this.grade,
    required this.status,
  });
}

class FeeRecord {
  final String student;
  final String due;
  final String paid;
  final String status;

  const FeeRecord({
    required this.student,
    required this.due,
    required this.paid,
    required this.status,
  });
}

class ActivityItem {
  final String user;
  final String action;
  final String module;
  final String time;
  final String status;

  const ActivityItem({
    required this.user,
    required this.action,
    required this.module,
    required this.time,
    required this.status,
  });
}

// ─── Static Data ───────────────────────────────────────────────────────────────

final List<ServiceCard> serviceCards = [
  const ServiceCard(
    label: 'Faculty Login',
    icon: Icons.person,
    color: AppColors.red,
  ),
  const ServiceCard(
    label: 'Student Login',
    icon: Icons.school,
    color: AppColors.blue,
  ),
  const ServiceCard(
    label: 'Print Admit Card',
    icon: Icons.badge,
    color: AppColors.purple,
  ),
  const ServiceCard(
    label: 'Alumni Record Update',
    icon: Icons.groups,
    color: AppColors.teal,
  ),
  const ServiceCard(
    label: 'Generate Fee Challan',
    icon: Icons.payment,
    color: AppColors.orange,
  ),
  const ServiceCard(
    label: 'Fee Clearance Form',
    icon: Icons.check_circle,
    color: AppColors.green,
  ),
  const ServiceCard(
    label: 'Student Complaint',
    icon: Icons.report_problem,
    color: AppColors.red,
  ),
  const ServiceCard(
    label: 'Track Complaint',
    icon: Icons.search,
    color: AppColors.darkSlate,
  ),
];

final List<AdminStat> adminStats = [
  const AdminStat(
    title: 'Students',
    subtitle: 'Manage all',
    value: '4,827',
    color: AppColors.blue,
    icon: Icons.people,
    panelKey: 'students',
  ),
  const AdminStat(
    title: 'Faculty',
    subtitle: 'Active staff',
    value: '312',
    color: AppColors.red,
    icon: Icons.person_pin,
    panelKey: 'faculty',
  ),
  const AdminStat(
    title: 'Courses',
    subtitle: 'Running',
    value: '148',
    color: AppColors.green,
    icon: Icons.book,
    panelKey: 'courses',
  ),
  const AdminStat(
    title: 'Fee Collection',
    subtitle: 'This month',
    value: 'Rs 2.4M',
    color: AppColors.orange,
    icon: Icons.attach_money,
    panelKey: 'fees',
  ),
  const AdminStat(
    title: 'Complaints',
    subtitle: 'Pending',
    value: '5',
    color: AppColors.purple,
    icon: Icons.feedback,
    panelKey: 'complaints',
  ),
  const AdminStat(
    title: 'Exams',
    subtitle: 'Upcoming',
    value: '18',
    color: AppColors.teal,
    icon: Icons.assignment,
    panelKey: 'exams',
  ),
  const AdminStat(
    title: 'Challans',
    subtitle: 'Unverified',
    value: '12',
    color: AppColors.pink,
    icon: Icons.receipt_long,
    panelKey: 'challan',
  ),
  const AdminStat(
    title: 'Settings',
    subtitle: 'System config',
    value: '→',
    color: AppColors.indigo,
    icon: Icons.settings,
    panelKey: 'settings',
  ),
];

final List<SidebarSection> sidebarSections = [
  SidebarSection(
    title: 'OVERVIEW',
    items: [
      const SidebarItem(
        label: 'Dashboard',
        icon: Icons.dashboard,
        panelKey: 'dashboard',
      ),
      const SidebarItem(
        label: 'Analytics',
        icon: Icons.bar_chart,
        panelKey: 'analytics',
        badge: 1,
      ),
    ],
  ),
  SidebarSection(
    title: 'USER MANAGEMENT',
    items: [
      const SidebarItem(
        label: 'Students',
        icon: Icons.people,
        panelKey: 'students',
      ),
      const SidebarItem(
        label: 'Faculty',
        icon: Icons.person_pin,
        panelKey: 'faculty',
      ),
      const SidebarItem(
        label: 'Admins',
        icon: Icons.shield,
        panelKey: 'admins',
      ),
    ],
  ),
  SidebarSection(
    title: 'ACADEMIC',
    items: [
      const SidebarItem(
        label: 'Courses',
        icon: Icons.book,
        panelKey: 'courses',
      ),
      const SidebarItem(
        label: 'Exams',
        icon: Icons.assignment,
        panelKey: 'exams',
      ),
      const SidebarItem(
        label: 'Results',
        icon: Icons.workspace_premium,
        panelKey: 'results',
      ),
      const SidebarItem(
        label: 'Attendance',
        icon: Icons.calendar_today,
        panelKey: 'attendance',
      ),
      const SidebarItem(
        label: 'Notices',
        icon: Icons.notifications,
        panelKey: 'notices',
      ),
    ],
  ),
  SidebarSection(
    title: 'FINANCE',
    items: [
      const SidebarItem(
        label: 'Fee Management',
        icon: Icons.attach_money,
        panelKey: 'fees',
      ),
      const SidebarItem(
        label: 'Challans',
        icon: Icons.receipt_long,
        panelKey: 'challan',
        badge: 12,
      ),
    ],
  ),
  SidebarSection(
    title: 'SERVICES',
    items: [
      const SidebarItem(
        label: 'Complaints',
        icon: Icons.feedback,
        panelKey: 'complaints',
        badge: 5,
      ),
      const SidebarItem(
        label: 'Admit Cards',
        icon: Icons.badge,
        panelKey: 'admitcards',
      ),
      const SidebarItem(
        label: 'Clearance',
        icon: Icons.checklist,
        panelKey: 'clearance',
      ),
      const SidebarItem(
        label: 'Alumni',
        icon: Icons.groups,
        panelKey: 'alumni',
      ),
    ],
  ),
  SidebarSection(
    title: 'SYSTEM',
    items: [
      const SidebarItem(
        label: 'Settings',
        icon: Icons.settings,
        panelKey: 'settings',
      ),
      const SidebarItem(
        label: 'Audit Logs',
        icon: Icons.description,
        panelKey: 'logs',
      ),
    ],
  ),
];

final List<Student> students = [
  const Student(
    id: 'KIU-2021-001',
    name: 'Ahmed Ali',
    department: 'Computer Science',
    semester: '7th',
    status: 'Active',
  ),
  const Student(
    id: 'KIU-2022-048',
    name: 'Sara Bibi',
    department: 'Education',
    semester: '5th',
    status: 'Active',
  ),
  const Student(
    id: 'KIU-2020-112',
    name: 'Zara Khan',
    department: 'Business Admin',
    semester: '9th',
    status: 'On Leave',
  ),
  const Student(
    id: 'KIU-2023-019',
    name: 'Usman Mir',
    department: 'Engineering',
    semester: '3rd',
    status: 'Active',
  ),
  const Student(
    id: 'KIU-2019-203',
    name: 'Fatima Shah',
    department: 'Sciences',
    semester: 'Graduated',
    status: 'Alumni',
  ),
];

final List<Complaint> complaints = [
  const Complaint(
    ticket: '#TKT-105',
    student: 'Ahmed Raza',
    subject: 'Fee not updated',
    date: 'May 9, 2026',
    status: 'Pending',
  ),
  const Complaint(
    ticket: '#TKT-104',
    student: 'Hina Iqbal',
    subject: 'Admit card error',
    date: 'May 8, 2026',
    status: 'Pending',
  ),
  const Complaint(
    ticket: '#TKT-103',
    student: 'Bilal Syed',
    subject: 'Portal login issue',
    date: 'May 7, 2026',
    status: 'Resolved',
  ),
];

final List<Transaction> transactions = [
  const Transaction(
    challan: 'CH-9041',
    student: 'Ali Hassan',
    amount: 'Rs 24,000',
    date: 'May 9, 2026',
    status: 'Paid',
  ),
  const Transaction(
    challan: 'CH-9040',
    student: 'Nida Baig',
    amount: 'Rs 18,500',
    date: 'May 8, 2026',
    status: 'Pending',
  ),
  const Transaction(
    challan: 'CH-9039',
    student: 'Kamran Taj',
    amount: 'Rs 22,000',
    date: 'May 7, 2026',
    status: 'Paid',
  ),
];

final List<FacultyMember> facultyMembers = [
  const FacultyMember(
    name: 'Dr. Nadia Aslam',
    department: 'Computer Science',
    email: 'nadia@kiu.edu.pk',
    status: 'Active',
  ),
  const FacultyMember(
    name: 'Prof. Zafar Ali',
    department: 'Business Admin',
    email: 'zafar@kiu.edu.pk',
    status: 'Active',
  ),
  const FacultyMember(
    name: 'Dr. Sana Rauf',
    department: 'Education',
    email: 'sana@kiu.edu.pk',
    status: 'On Leave',
  ),
  const FacultyMember(
    name: 'Mr. Bilal Khan',
    department: 'Sciences',
    email: 'bilal@kiu.edu.pk',
    status: 'Active',
  ),
];

final List<CourseItem> courseCatalog = [
  const CourseItem(
    code: 'CS-401',
    title: 'Advanced Algorithms',
    instructor: 'Dr. Nadia Aslam',
    enrolled: '124',
    status: 'Open',
  ),
  const CourseItem(
    code: 'BA-302',
    title: 'Organizational Behaviour',
    instructor: 'Prof. Zafar Ali',
    enrolled: '96',
    status: 'Open',
  ),
  const CourseItem(
    code: 'ED-205',
    title: 'Assessment Strategies',
    instructor: 'Dr. Sana Rauf',
    enrolled: '78',
    status: 'Closed',
  ),
  const CourseItem(
    code: 'SC-150',
    title: 'Environmental Science',
    instructor: 'Mr. Bilal Khan',
    enrolled: '112',
    status: 'Open',
  ),
];

final List<ExamSchedule> examSchedule = [
  const ExamSchedule(
    subject: 'Algorithms',
    date: 'Jun 12, 2026',
    time: '09:00 AM',
    venue: 'Hall A',
    status: 'Scheduled',
  ),
  const ExamSchedule(
    subject: 'Financial Accounting',
    date: 'Jun 14, 2026',
    time: '11:00 AM',
    venue: 'Hall B',
    status: 'Scheduled',
  ),
  const ExamSchedule(
    subject: 'Educational Psychology',
    date: 'Jun 16, 2026',
    time: '02:00 PM',
    venue: 'Hall C',
    status: 'Scheduled',
  ),
];

final List<NoticeItem> noticeItems = [
  const NoticeItem(
    title: 'New Academic Calendar',
    description:
        'The updated academic calendar for Fall 2026 is now available.',
    date: 'May 11, 2026',
  ),
  const NoticeItem(
    title: 'Exam Hall Assignments',
    description:
        'Final exam hall assignments have been published for all departments.',
    date: 'May 10, 2026',
  ),
  const NoticeItem(
    title: 'Fee Submission Deadline',
    description: 'Fee submission deadline extended to June 5, 2026.',
    date: 'May 8, 2026',
  ),
];

final List<AttendanceSummary> attendanceSummaries = [
  const AttendanceSummary(
    section: 'CS 7th Semester',
    present: 86,
    absent: 5,
    percent: '94%',
  ),
  const AttendanceSummary(
    section: 'BA 5th Semester',
    present: 79,
    absent: 7,
    percent: '92%',
  ),
  const AttendanceSummary(
    section: 'ED 5th Semester',
    present: 68,
    absent: 9,
    percent: '88%',
  ),
];

final List<ResultRecord> results = [
  const ResultRecord(
    student: 'Ahmed Ali',
    subject: 'Algorithms',
    grade: 'A',
    status: 'Passed',
  ),
  const ResultRecord(
    student: 'Sara Bibi',
    subject: 'Educational Psychology',
    grade: 'A-',
    status: 'Passed',
  ),
  const ResultRecord(
    student: 'Usman Mir',
    subject: 'Environmental Science',
    grade: 'B+',
    status: 'Passed',
  ),
];

final List<FeeRecord> feeRecords = [
  const FeeRecord(
    student: 'Ahmed Ali',
    due: 'Rs 24,000',
    paid: 'Rs 18,000',
    status: 'Pending',
  ),
  const FeeRecord(
    student: 'Sara Bibi',
    due: 'Rs 18,500',
    paid: 'Rs 18,500',
    status: 'Paid',
  ),
  const FeeRecord(
    student: 'Zara Khan',
    due: 'Rs 22,000',
    paid: 'Rs 0',
    status: 'Pending',
  ),
];

final List<ActivityItem> recentActivity = [
  const ActivityItem(
    user: 'Ahmed Raza',
    action: 'Submitted complaint',
    module: 'Complaints',
    time: '2 min ago',
    status: 'Pending',
  ),
  const ActivityItem(
    user: 'Sara Bibi',
    action: 'Downloaded admit card',
    module: 'Exams',
    time: '8 min ago',
    status: 'Done',
  ),
  const ActivityItem(
    user: 'Ali Hassan',
    action: 'Fee challan generated',
    module: 'Finance',
    time: '15 min ago',
    status: 'Done',
  ),
  const ActivityItem(
    user: 'Prof. Khan',
    action: 'Updated course content',
    module: 'Courses',
    time: '1 hr ago',
    status: 'Done',
  ),
  const ActivityItem(
    user: 'Zara Ahmed',
    action: 'Clearance requested',
    module: 'Clearance',
    time: '2 hr ago',
    status: 'Pending',
  ),
];
