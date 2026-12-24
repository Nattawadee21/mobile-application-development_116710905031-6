import 'package:flutter/material.dart';

// LEVEL 3 — WEEKLY SCHEDULE
// Fixed heading alignment, matching cards, icon consistency, overflow handling, and Tuesday text.
class Challenge3ScheduleApp extends StatelessWidget {
  const Challenge3ScheduleApp({super.key});

  Widget _buildScheduleCard({
    required String time,
    required String courseTitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.indigo.shade100),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.schedule,
            color: Colors.indigo,
            size: 20,
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 96,
            child: Text(
              time,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.indigo,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              courseTitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                height: 1.35,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey.shade50,
        appBar: AppBar(
          title: const Text('Class Schedule'),
          centerTitle: true,
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Monday',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 18),
              _buildScheduleCard(
                time: '09:00–12:00',
                courseTitle: 'Mobile Application Program Development Laboratory',
              ),
              const SizedBox(height: 16),
              _buildScheduleCard(
                time: '13:00–16:00',
                courseTitle:
                    'Introduction to Modern Cloud Infrastructure and Services',
              ),
              const SizedBox(height: 18),
              Text(
                'No classes on Tuesday',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
