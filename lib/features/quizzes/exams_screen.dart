import 'package:flutter/material.dart';

class ExamsScreen extends StatelessWidget {
  const ExamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mockExams = [
      {
        'title': 'Midterm Exam - Computer Science',
        'course': 'CS101',
        'date': '2026-05-25 10:00 AM',
        'duration': '2 hours',
        'location': 'Room 101',
        'status': 'Scheduled',
      },
      {
        'title': 'Quiz - Advanced Mathematics',
        'course': 'MATH201',
        'date': '2026-05-20 02:00 PM',
        'duration': '1 hour',
        'location': 'Lab 201',
        'status': 'Scheduled',
      },
      {
        'title': 'Final Exam - English',
        'course': 'ENG150',
        'date': '2026-06-15 09:00 AM',
        'duration': '3 hours',
        'location': 'Hall A',
        'status': 'Scheduled',
      },
      {
        'title': 'Lab Test - Physics',
        'course': 'PHY101',
        'date': '2026-05-22 03:00 PM',
        'duration': '2 hours',
        'location': 'Physics Lab',
        'status': 'Completed',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Exams & Quizzes'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockExams.length,
        itemBuilder: (context, index) {
          final exam = mockExams[index] as Map<String, dynamic>;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          exam['title'],
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Chip(
                        label: Text(exam['status']),
                        backgroundColor: exam['status'] == 'Completed'
                            ? Colors.green.shade100
                            : Colors.blue.shade100,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    exam['course'],
                    style: TextStyle(color: Colors.blue.shade600, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 16,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          exam['date'],
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.schedule,
                        size: 16,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Duration: ${exam['duration']}',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 16,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        exam['location'],
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  if (exam['status'] == 'Scheduled') ...[
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text('View Details'),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
