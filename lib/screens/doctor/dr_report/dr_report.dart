import 'package:flutter/material.dart';

class DoctorReportsPage extends StatelessWidget {
  const DoctorReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reports"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Text(
              "Monthly Overview",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Stats Cards
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatCard("Total Patients", "120", Icons.people),
                _buildStatCard("Appointments", "45", Icons.calendar_today),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatCard("Completed", "40", Icons.check_circle),
                _buildStatCard("Cancelled", "5", Icons.cancel),
              ],
            ),
            const SizedBox(height: 24),

            // Reports Section
            const Text(
              "Recent Reports",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            _buildReportCard(
              "Blood Test - Yash Sharma",
              "Date: 10 Aug 2025",
              "Normal range",
            ),
            _buildReportCard(
              "X-Ray - Nidhi Verma",
              "Date: 14 Aug 2025",
              "Minor issue detected",
            ),
            _buildReportCard(
              "MRI Scan - Patient 3",
              "Date: 15 Aug 2025",
              "Detailed review required",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Expanded(
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(icon, color: Colors.blue, size: 30),
              const SizedBox(height: 10),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(title, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReportCard(String title, String date, String status) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: const Icon(Icons.description, color: Colors.blue),
        title: Text(title),
        subtitle: Text("$date\nStatus: $status"),
        trailing: ElevatedButton(
          child: const Text("View"),
          onPressed: () {
            // 👉 Navigate to detailed report page
          },
        ),
      ),
    );
  }
}
