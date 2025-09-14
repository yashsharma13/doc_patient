import 'package:flutter/material.dart';

class DoctorPatientsPage extends StatelessWidget {
  const DoctorPatientsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Patients"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: 5, // Example count, later replace with real data
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundImage: AssetImage("assets/images/doctor.jpg"),
              ),
              title: Text("Patient ${index + 1}"),
              subtitle: const Text("Age: 30 | Gender: Male"),
              trailing: IconButton(
                icon: const Icon(Icons.arrow_forward_ios, size: 18),
                onPressed: () {
                  // 👉 Navigate to Patient Details Page
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PatientDetailsPage(
                        patientName: "Patient ${index + 1}",
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class PatientDetailsPage extends StatelessWidget {
  final String patientName;

  const PatientDetailsPage({super.key, required this.patientName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(patientName), backgroundColor: Colors.blue),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage("assets/images/doctor.jpg"),
            ),
            const SizedBox(height: 20),
            Text(
              patientName,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text("Age: 30"),
            const Text("Gender: Male"),
            const Text("Blood Group: B+"),
            const SizedBox(height: 20),
            const Text(
              "Medical History",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: const [
                  ListTile(
                    leading: Icon(Icons.medical_services),
                    title: Text("Diabetes - Diagnosed in 2022"),
                  ),
                  ListTile(
                    leading: Icon(Icons.medical_services),
                    title: Text("Hypertension - Diagnosed in 2023"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
