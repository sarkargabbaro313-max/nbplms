import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/providers/auth_provider.dart';

class FacultyDashboardScreen extends StatelessWidget {
  const FacultyDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.user;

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
              'Welcome, ${(user?.email ?? 'Faculty').split('@')[0]}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'Role: FACULTY',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 24),
            const Text(
              'Faculty Portal',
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
                  'My Courses',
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
                  'Exams & Quizzes',
                  Icons.quiz,
                  Colors.orange,
                  () => context.push('/exams'),
                ),
                _buildFeatureCard(
                  context,
                  'Results & Grades',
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
                _buildFeatureCard(
                  context,
                  'Student Management',
                  Icons.people,
                  Colors.indigo,
                  () => context.push('/students'),
                ),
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
