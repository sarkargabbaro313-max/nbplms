import 'package:flutter/material.dart';

class NoticeboardScreen extends StatelessWidget {
  const NoticeboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mockNotices = [
      {
        'title': 'Semester Break Announcement',
        'date': '2026-04-08',
        'category': 'General',
        'content':
            'Semester break starts from May 1. All classes will be suspended during this period.',
      },
      {
        'title': 'Final Exam Schedule Released',
        'date': '2026-04-05',
        'category': 'Academics',
        'content':
            'Download the final exam schedule from the portal. Classes will end on May 15.',
      },
      {
        'title': 'Fee Payment Deadline Extended',
        'date': '2026-04-02',
        'category': 'Finance',
        'content':
            'Fee payment deadline has been extended to April 30, 2026. No late fee will be charged.',
      },
      {
        'title': 'New Library Hours',
        'date': '2026-03-30',
        'category': 'General',
        'content':
            'Library will now open from 8 AM to 8 PM daily. Weekend timing: 10 AM to 6 PM.',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Noticeboard'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockNotices.length,
        itemBuilder: (context, index) {
          final notice = mockNotices[index] as Map<String, dynamic>;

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
                          notice['title'],
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Chip(
                        label: Text(notice['category']),
                        backgroundColor: notice['category'] == 'Academics'
                            ? Colors.purple.shade100
                            : notice['category'] == 'Finance'
                            ? Colors.orange.shade100
                            : Colors.blue.shade100,
                        labelStyle: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    notice['date'],
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    notice['content'],
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text('Read More'),
                    ),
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
