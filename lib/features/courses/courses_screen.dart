import 'package:flutter/material.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mockCourses = [
      {
        'code': 'CS101',
        'title': 'Introduction to Computer Science',
        'instructor': 'Dr. Ahmed Khan',
        'status': 'Active',
        'progress': 75,
      },
      {
        'code': 'MATH201',
        'title': 'Advanced Mathematics',
        'instructor': 'Prof. Fatima Ali',
        'status': 'Active',
        'progress': 60,
      },
      {
        'code': 'ENG150',
        'title': 'English Composition',
        'instructor': 'Dr. Hassan Abbas',
        'status': 'Completed',
        'progress': 100,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('My Courses'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockCourses.length,
        itemBuilder: (context, index) {
          final course = mockCourses[index] as Map<String, dynamic>;
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        course['code'],
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      Chip(
                        label: Text(course['status']),
                        backgroundColor: course['status'] == 'Active'
                            ? Colors.green.shade100
                            : Colors.grey.shade100,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    course['title'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Instructor: ${course['instructor']}',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: course['progress'] / 100,
                      minHeight: 6,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.book),
                        label: const Text('Materials'),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.assignment),
                        label: const Text('Assignments'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
