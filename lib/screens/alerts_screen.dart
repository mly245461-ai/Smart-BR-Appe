import 'package:flutter/material.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = [
      {
        'title': 'No alerts',
        'description': 'Your health readings will appear here.',
        'icon': Icons.check_circle_outline,
      },
      {
        'title': 'Temperature monitoring',
        'description': 'Unusual temperature changes will be shown here.',
        'icon': Icons.thermostat,
      },
      {
        'title': 'Device connection',
        'description': 'You will be notified if the device disconnects.',
        'icon': Icons.bluetooth,
      },
    ];

    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Notifications',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Health and device notifications',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          ...alerts.map(
            (alert) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: Icon(
                  alert['icon'] as IconData,
                  color: const Color(0xFF713B65),
                  size: 30,
                ),
                title: Text(alert['title'] as String),
                subtitle: Text(alert['description'] as String),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Important: Smart-BR is a monitoring project, not a medical diagnostic device.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
