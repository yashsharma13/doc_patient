import 'package:flutter/material.dart';
import 'package:wellbeing_doctor/screens/doctor/d_appointment/dr_appointment.dart';
import 'package:wellbeing_doctor/screens/doctor/dr_report/dr_report.dart';
import 'package:wellbeing_doctor/screens/doctor/dr_setting/dr_setting.dart';
import 'package:wellbeing_doctor/screens/doctor/my_patient/dr_patient.dart';

class DoctorDashboardPage extends StatelessWidget {
  final String doctorName;
  final String specialization;
  final String country;

  const DoctorDashboardPage({
    super.key,
    required this.doctorName,
    required this.specialization,
    required this.country,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blue,
        title: Text("Welcome, Dr. $doctorName"),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () {
              // TODO: Notifications Page
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              // TODO: Logout
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Doctor Profile Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage("assets/images/doctor.jpg"),
                ),
                title: Text(
                  "Dr. $doctorName",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text("$specialization • $country"),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    // TODO: Edit Profile
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Stats Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatCard("Today", "5", Icons.calendar_today),
                _buildStatCard("Patients", "120", Icons.people),
                _buildStatCard("Pending", "3", Icons.schedule),
              ],
            ),
            const SizedBox(height: 20),

            // Upcoming Appointments
            const Text(
              "Upcoming Appointments",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildAppointmentCard("Yash Sharma", "10:00 AM", "Video Call"),
            _buildAppointmentCard("Nidhi Verma", "11:30 AM", "Clinic Visit"),

            const SizedBox(height: 20),

            // Quick Actions
            const Text(
              "Quick Actions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildActionCard(Icons.calendar_month, "My Appointments", () {
                  // 👉 Navigate to Doctor Appointments Page
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DoctorAppointmentsPage(),
                    ),
                  );
                }),

                _buildActionCard(Icons.people, "My Patients", () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DoctorPatientsPage(),
                    ),
                  );
                }),
                _buildActionCard(Icons.bar_chart, "Reports", () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DoctorReportsPage(),
                    ),
                  );
                }),
                _buildActionCard(Icons.settings, "Settings", () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DoctorSettingsPage(),
                    ),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String count, IconData icon) {
    return Expanded(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(icon, size: 28, color: Colors.blue),
              const SizedBox(height: 8),
              Text(
                count,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                title,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppointmentCard(String patient, String time, String type) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(patient),
        subtitle: Text("$time • $type"),
        trailing: ElevatedButton(
          onPressed: () {
            // TODO: Open appointment details
          },
          child: const Text("Open"),
        ),
      ),
    );
  }

  Widget _buildActionCard(IconData icon, String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 3,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: Colors.blue),
              const SizedBox(height: 10),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}
