import 'package:flutter/material.dart';

class AssignmentsScreen extends StatelessWidget {
  const AssignmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mockAssignments = [
      {
        'title': 'Database Design Project',
        'course': 'CS201',
        'dueDate': '2026-05-15',
        'status': 'Pending',
        'marks': '0/100',
      },
      {
        'title': 'Linear Algebra Problems',
        'course': 'MATH201',
        'dueDate': '2026-05-10',
        'status': 'Submitted',
        'marks': '85/100',
      },
      {
        'title': 'Research Paper',
        'course': 'ENG150',
        'dueDate': '2026-05-01',
        'status': 'Submitted',
        'marks': '92/100',
      },
      {
        'title': 'Physics Lab Report',
        'course': 'PHY101',
        'dueDate': '2026-05-20',
        'status': 'In Progress',
        'marks': 'N/A',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Assignments'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockAssignments.length,
        itemBuilder: (context, index) {
          final assignment = mockAssignments[index] as Map<String, dynamic>;
          final isOverdue =
              assignment['dueDate'].toString().compareTo('2026-04-09') < 0;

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
                          assignment['title'],
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Chip(
                        label: Text(assignment['status']),
                        backgroundColor: assignment['status'] == 'Submitted'
                            ? Colors.green.shade100
                            : assignment['status'] == 'In Progress'
                            ? Colors.blue.shade100
                            : Colors.orange.shade100,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Course: ${assignment['course']}',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Due: ${assignment['dueDate']}',
                    style: TextStyle(
                      color: isOverdue ? Colors.red : Colors.grey.shade600,
                      fontSize: 12,
                      fontWeight: isOverdue
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Marks: ${assignment['marks']}',
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.download, size: 16),
                        label: const Text('Submit'),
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
