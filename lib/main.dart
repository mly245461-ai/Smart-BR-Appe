import 'package:flutter/material.dart';

void main() {
  runApp(const SmartBRApp());
}

class SmartBRApp extends StatelessWidget {
  const SmartBRApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart-BR',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF9B477A),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int page = 0;

  final pages = const [
    Center(child: Text('الرئيسية - Smart BR')),
    Center(child: Text('التنبيهات')),
    Center(child: Text('المساعد الذكي')),
    Center(child: Text('السجل')),
    Center(child: Text('ملفي الشخصي')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart-BR'),
        centerTitle: true,
      ),
      body: pages[page],
      bottomNavigationBar: NavigationBar(
        selectedIndex: page,
        onDestinationSelected: (value) {
          setState(() => page = value);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications),
            label: 'التنبيهات',
          ),
          NavigationDestination(
            icon: Icon(Icons.smart_toy),
            label: 'المساعد',
          ),
          NavigationDestination(
            icon: Icon(Icons.history),
            label: 'السجل',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'ملفي',
          ),
        ],
      ),
    );
  }
}
