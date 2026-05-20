import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/signup_screen.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../screens/home_screen.dart';
import '../../screens/student/student_dashboard_screen.dart';
import '../../screens/teacher/faculty_dashboard_screen.dart';
import '../../features/dashboard/pre_login_dashboard.dart';
import '../../features/courses/courses_screen.dart';
import '../../features/assignments/assignments_screen.dart';
import '../../features/quizzes/exams_screen.dart';
import '../../screens/shared/results_screen.dart';
import '../../features/notifications/noticeboard_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../screens/admin/admin_login_screen.dart';
import '../../screens/admin/admin_registration_screen.dart';
import '../../screens/admin/admin_dashboard_screen.dart';
import '../../screens/admin/admin_section_screen.dart';
import '../../screens/admin/dashboard_panel.dart';
import '../providers/auth_provider.dart';

class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(title),
      ),
      body: Center(child: Text('$title - Coming Soon')),
    );
  }
}

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        redirect: (context, state) {
          final authProvider = Provider.of<AuthProvider>(
            context,
            listen: false,
          );
          if (!authProvider.isAuthenticated) {
            return null;
          }
          final role = authProvider.role;
          if (role == 'student') {
            return '/dashboard';
          } else if (role == 'teacher' || role == 'faculty') {
            return '/dashboard';
          } else if (role == 'admin') {
            return '/admin-dashboard';
          }
          return '/dashboard';
        },
        builder: (context, state) {
          final authProvider = Provider.of<AuthProvider>(context);
          if (!authProvider.isAuthenticated) {
            return const PreLoginDashboard();
          }

          final role = authProvider.role;
          if (role == 'student') {
            return const StudentDashboardScreen();
          } else if (role == 'teacher' || role == 'faculty') {
            return const FacultyDashboardScreen();
          } else {
            return const DashboardScreen();
          }
        },
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/courses',
        builder: (context, state) => const CoursesScreen(),
      ),
      GoRoute(
        path: '/assignments',
        builder: (context, state) => const AssignmentsScreen(),
      ),
      GoRoute(path: '/exams', builder: (context, state) => const ExamsScreen()),
      GoRoute(
        path: '/results',
        builder: (context, state) => const ResultsScreen(),
      ),
      GoRoute(
        path: '/noticeboard',
        builder: (context, state) => const NoticeboardScreen(),
      ),
      GoRoute(
        path: '/fee',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Fee Management'),
      ),
      GoRoute(
        path: '/complaints',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Complaints'),
      ),
      GoRoute(
        path: '/admit-card',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Admit Card'),
      ),
      GoRoute(
        path: '/manage-courses',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Manage Courses'),
      ),
      GoRoute(
        path: '/grade-assignments',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Grade Assignments'),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/timetable',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Timetable'),
      ),
      GoRoute(
        path: '/fee-challan',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Generate Fee Challan'),
      ),
      GoRoute(
        path: '/transport',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Transport Application'),
      ),
      GoRoute(
        path: '/calendar',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Academic Calendar'),
      ),
      GoRoute(
        path: '/arrange-classes',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Arrange Classes'),
      ),
      GoRoute(
        path: '/library',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Library Resources'),
      ),
      GoRoute(
        path: '/surveys',
        builder: (context, state) => const PlaceholderScreen(title: 'Surveys'),
      ),
      GoRoute(
        path: '/services',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'e-Services'),
      ),
      GoRoute(
        path: '/projects',
        builder: (context, state) => const PlaceholderScreen(title: 'Projects'),
      ),
      GoRoute(
        path: '/about',
        builder: (context, state) => const PlaceholderScreen(title: 'About Us'),
      ),
      GoRoute(
        path: '/contact',
        builder: (context, state) => const PlaceholderScreen(title: 'Contact'),
      ),
      GoRoute(
        path: '/help',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Help & Support'),
      ),
      GoRoute(
        path: '/policies',
        builder: (context, state) => const PlaceholderScreen(title: 'Policies'),
      ),
      GoRoute(
        path: '/alumni',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Alumni Record Update'),
      ),
      GoRoute(
        path: '/fee-clearance',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Fee Clearance Form'),
      ),
      GoRoute(
        path: '/track-complaint',
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Track Complaint'),
      ),
      // Admin routes
      GoRoute(
        path: '/admin-login',
        builder: (context, state) => const AdminLoginScreen(),
      ),
      GoRoute(
        path: '/admin-registration/:email',
        builder: (context, state) {
          final email = state.pathParameters['email'] ?? '';
          return AdminRegistrationScreen(email: email);
        },
      ),
      ShellRoute(
        builder: (context, state, child) => AdminDashboardScreen(child: child),
        redirect: (context, state) {
          final authProvider = Provider.of<AuthProvider>(
            context,
            listen: false,
          );
          if (authProvider.role != 'admin') {
            return '/admin-login';
          }
          return null;
        },
        routes: [
          GoRoute(
            path: '/admin-dashboard',
            builder: (context, state) => const DashboardPanel(),
          ),
          GoRoute(
            path: '/admin-dashboard/students',
            builder: (context, state) =>
                const AdminSectionScreen(panelKey: 'students'),
          ),
          GoRoute(
            path: '/admin-dashboard/faculty',
            builder: (context, state) =>
                const AdminSectionScreen(panelKey: 'faculty'),
          ),
          GoRoute(
            path: '/admin-dashboard/courses',
            builder: (context, state) =>
                const AdminSectionScreen(panelKey: 'courses'),
          ),
          GoRoute(
            path: '/admin-dashboard/attendance',
            builder: (context, state) =>
                const AdminSectionScreen(panelKey: 'attendance'),
          ),
          GoRoute(
            path: '/admin-dashboard/exams',
            builder: (context, state) =>
                const AdminSectionScreen(panelKey: 'exams'),
          ),
          GoRoute(
            path: '/admin-dashboard/results',
            builder: (context, state) =>
                const AdminSectionScreen(panelKey: 'results'),
          ),
          GoRoute(
            path: '/admin-dashboard/notices',
            builder: (context, state) =>
                const AdminSectionScreen(panelKey: 'notices'),
          ),
          GoRoute(
            path: '/admin-dashboard/fees',
            builder: (context, state) =>
                const AdminSectionScreen(panelKey: 'fees'),
          ),
          GoRoute(
            path: '/admin-dashboard/settings',
            builder: (context, state) =>
                const AdminSectionScreen(panelKey: 'settings'),
          ),
        ],
      ),
    ],
  );
}
