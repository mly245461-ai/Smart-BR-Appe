import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart-BR'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Text(
            'Welcome to Smart-BR',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: Icon(Icons.thermostat, size: 35),
              title: Text('Current Temperature'),
              subtitle: Text('Waiting for sensor readings...'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.bluetooth),
              title: Text('Device Connection'),
              subtitle: Text('Not connected'),
            ),
          ),
        ],
      ),
    );
  }
}
