import 'package:flutter/material.dart';
import 'package:wellbeing_doctor/screens/doctor/change_password/change_pass.dart';
import 'package:wellbeing_doctor/screens/doctor/edit_profile/edit_profile.dart';

class DoctorSettingsPage extends StatelessWidget {
  const DoctorSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Account",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          _buildSettingsTile(
            icon: Icons.person,
            title: "Edit Profile",
            onTap: () {
              // Navigate to Edit Profile Page
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const DoctorProfilePage(),
                ),
              );
            },
          ),
          _buildSettingsTile(
            icon: Icons.lock,
            title: "Change Password",
            onTap: () {
              // Navigate to Change Password Page
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ChangePasswordPage(),
                ),
              );
            },
          ),
          _buildSettingsTile(
            icon: Icons.language,
            title: "Language",
            onTap: () {
              // Change app language
            },
          ),
          _buildSettingsTile(
            icon: Icons.notifications,
            title: "Notification Settings",
            onTap: () {
              // Notification preferences
            },
          ),
          const SizedBox(height: 20),
          const Text(
            "App",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          _buildSettingsTile(
            icon: Icons.info,
            title: "About",
            onTap: () {
              // Show about dialog
            },
          ),
          _buildSettingsTile(
            icon: Icons.logout,
            title: "Logout",
            onTap: () {
              // Logout logic
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
