import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/providers/auth_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.user;
    final role = authProvider.role;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'New Beacon Higher Secondary School and Degree College Gilgit LMS',
        ),
        actions: [
          IconButton(
            onPressed: () => authProvider.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome, ${(user?.email ?? 'User').split('@')[0]}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Role: ${role?.toUpperCase() ?? 'Unknown'}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            const Text(
              'Quick Access',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildFeatureCard(
                  context,
                  'Courses',
                  Icons.book,
                  Colors.blue,
                  () => context.push('/courses'),
                ),
                _buildFeatureCard(
                  context,
                  'Assignments',
                  Icons.assignment,
                  Colors.green,
                  () => context.push('/assignments'),
                ),
                _buildFeatureCard(
                  context,
                  'Exams',
                  Icons.quiz,
                  Colors.orange,
                  () => context.push('/exams'),
                ),
                _buildFeatureCard(
                  context,
                  'Results',
                  Icons.grade,
                  Colors.purple,
                  () => context.push('/results'),
                ),
                _buildFeatureCard(
                  context,
                  'Noticeboard',
                  Icons.announcement,
                  Colors.red,
                  () => context.push('/noticeboard'),
                ),
                _buildFeatureCard(
                  context,
                  'Fee Management',
                  Icons.payment,
                  Colors.teal,
                  () => context.push('/fee'),
                ),
                if (role == 'student') ...[
                  _buildFeatureCard(
                    context,
                    'Complaints',
                    Icons.report_problem,
                    Colors.amber,
                    () => context.push('/complaints'),
                  ),
                  _buildFeatureCard(
                    context,
                    'Admit Card',
                    Icons.card_membership,
                    Colors.indigo,
                    () => context.push('/admit-card'),
                  ),
                ],
                if (role == 'teacher') ...[
                  _buildFeatureCard(
                    context,
                    'Manage Courses',
                    Icons.school,
                    Colors.cyan,
                    () => context.push('/manage-courses'),
                  ),
                  _buildFeatureCard(
                    context,
                    'Grade Assignments',
                    Icons.edit,
                    Colors.pink,
                    () => context.push('/grade-assignments'),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Courses'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              // Home - already here
              break;
            case 1:
              context.push('/courses');
              break;
            case 2:
              context.push('/profile');
              break;
          }
        },
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: color),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
