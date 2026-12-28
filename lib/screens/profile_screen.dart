import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 20),
        const Center(
          child: CircleAvatar(
            radius: 50,
            backgroundColor: Color(0xFFEADCE7),
            child: Icon(Icons.person, size: 55, color: Color(0xFF713B65)),
          ),
        ),
        const SizedBox(height: 15),
        const Center(
          child: Text(
            'My Profile',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 25),
        _item(Icons.person_outline, 'Personal Information'),
        _item(Icons.medical_information_outlined, 'Medical History'),
        _item(Icons.email_outlined, 'Email Address'),
        _item(Icons.language, 'Language'),
        _item(Icons.lock_outline, 'Privacy and Security'),
        _item(Icons.edit_outlined, 'Edit Profile'),
        _item(Icons.logout, 'Sign Out'),
        const SizedBox(height: 20),
        const Center(
          child: Text('Smart-BR Health Profile'),
        ),
      ],
    );
  }

  static Widget _item(IconData icon, String title) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF713B65)),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
      ),
    );
  }
}
