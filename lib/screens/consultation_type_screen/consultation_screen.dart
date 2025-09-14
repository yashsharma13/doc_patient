import 'package:flutter/material.dart';
import '../../widgets/consultation_option_card.dart';
import '../doctor_list/doctor_list_screen.dart';

class ConsultationTypeScreen extends StatelessWidget {
  final String specialization;

  const ConsultationTypeScreen({super.key, required this.specialization});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: theme.scaffoldBackgroundColor,
        iconTheme: IconThemeData(color: theme.textTheme.bodyMedium?.color),
      ),
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "How would you like to consult your $specialization Specialist?",
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),

            // In-clinic card
            ConsultationOptionCard(
              color: isDark
                  ? const Color.fromARGB(255, 79, 147, 145)
                  : const Color(0xFFDDF3FF),
              icon: Icons.home,
              iconColor: Colors.blue,
              title: "Book In-clinic Appointment",
              subtitle:
                  "Book an appointment with a top $specialization specialist in Indore",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DoctorListScreen(
                      specialization: specialization,
                      consultationType: "In-clinic",
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            // Video consultation card
            ConsultationOptionCard(
              color: isDark
                  ? const Color.fromARGB(255, 138, 102, 185)
                  : const Color(0xFFEDE0FF),
              icon: Icons.videocam,
              iconColor: Colors.purple,
              title: "Book Video Consultation",
              subtitle: "Consult with a $specialization specialist online now!",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DoctorListScreen(
                      specialization: specialization,
                      consultationType: "Video",
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
