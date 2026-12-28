import 'package:flutter/material.dart';

class HealthScreen extends StatelessWidget {
  const HealthScreen({super.key});

  final topics = const [
    ['Breast Cancer', 'Learn about symptoms and risk factors.'],
    ['Breast Health', 'Understand breast health and self-awareness.'],
    ['Temperature Monitoring', 'Learn about thermal changes.'],
    ['Early Detection', 'Understand the importance of medical screening.'],
    ['When to Visit a Doctor', 'Recognize symptoms that need medical attention.'],
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Health Education',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        ...topics.map(
          (topic) => Card(
            child: ListTile(
              leading: const Icon(
                Icons.health_and_safety,
                color: Color(0xFF713B65),
              ),
              title: Text(topic[0]),
              subtitle: Text(topic[1]),
              trailing: const Icon(Icons.arrow_forward_ios, size: 15),
            ),
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          'Temperature measurements cannot diagnose or rule out breast cancer.',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}
