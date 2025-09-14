import 'package:flutter/material.dart';

class DoctorAppointmentsPage extends StatefulWidget {
  const DoctorAppointmentsPage({super.key});

  @override
  State<DoctorAppointmentsPage> createState() => _DoctorAppointmentsPageState();
}

class _DoctorAppointmentsPageState extends State<DoctorAppointmentsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Appointments"),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "Pending"),
            Tab(text: "Accepted"),
            Tab(text: "Completed"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPendingAppointments(),
          _buildAcceptedAppointments(),
          _buildCompletedAppointments(),
        ],
      ),
    );
  }

  Widget _buildPendingAppointments() {
    return ListView.builder(
      itemCount: 3,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            title: const Text("Patient Name"),
            subtitle: const Text(
              "Date: 20 Aug 2025 | Time: 5:00 PM\nType: Video Call",
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.check, color: Colors.green),
                  onPressed: () {
                    // Accept logic
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.red),
                  onPressed: () {
                    // Reject logic
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAcceptedAppointments() {
    return ListView.builder(
      itemCount: 2,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            title: const Text("Patient Name"),
            subtitle: const Text(
              "Date: 22 Aug 2025 | Time: 6:00 PM\nType: Clinic Visit",
            ),
            trailing: ElevatedButton(
              child: const Text("Join Call"),
              onPressed: () {
                // Open video call screen
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildCompletedAppointments() {
    return ListView.builder(
      itemCount: 2,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            title: const Text("Patient Name"),
            subtitle: const Text(
              "Completed on: 15 Aug 2025 | Type: Clinic Visit",
            ),
            trailing: const Icon(Icons.check_circle, color: Colors.green),
          ),
        );
      },
    );
  }
}
