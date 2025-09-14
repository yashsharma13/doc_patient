import 'package:flutter/material.dart';
import 'package:wellbeing_doctor/routes/app_routes.dart';
import 'package:wellbeing_doctor/widgets/custom_appbar.dart';
import 'package:wellbeing_doctor/widgets/custom_button.dart';
import '../../models/appointment_model.dart';
import '../../services/appointment_repository.dart';
import 'package:intl/intl.dart';

class MyAppointmentsScreen extends StatelessWidget {
  const MyAppointmentsScreen({super.key});

  DateTime _getAppointmentDateTime(AppointmentModel appointment) {
    try {
      final timeFormat = DateFormat("hh:mm a"); // e.g. "10:30 PM"
      final parsedTime = timeFormat.parse(appointment.time);

      return DateTime(
        appointment.date.year,
        appointment.date.month,
        appointment.date.day,
        parsedTime.hour,
        parsedTime.minute,
      );
    } catch (e) {
      debugPrint("Time parse error: $e");
      return appointment.date; // fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    final appointments = AppointmentRepository.appointments;

    final textTheme = Theme.of(context).textTheme;
    final cardColor = Theme.of(context).cardColor;
    final shadowColor = Theme.of(context).shadowColor;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: CustomAppBar(title: "My Appointments"),
      body: appointments.isEmpty
          ? Center(
              child: Text(
                "No appointments yet",
                style: textTheme.bodyMedium?.copyWith(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: appointments.length,
              itemBuilder: (context, index) {
                final appointment = appointments[index];
                final appointmentDateTime = _getAppointmentDateTime(
                  appointment,
                );

                final now = DateTime.now();
                final appointmentEnd = appointmentDateTime.add(
                  const Duration(minutes: 30),
                );

                final isAvailable =
                    now.isAfter(appointmentDateTime) &&
                    now.isBefore(appointmentEnd);

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: shadowColor.withOpacity(0.15),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.appointmentDetails,
                            arguments: appointment,
                          );
                        },
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                appointment.imageUrl,
                                height: 60,
                                width: 60,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    appointment.name,
                                    style: textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    appointment.specialization,
                                    style: textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "${appointment.date.day}/${appointment.date.month}/${appointment.date.year} • ${appointment.time}",
                                    style: textTheme.bodySmall?.copyWith(
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "Type: ${appointment.type}",
                                    style: textTheme.bodySmall?.copyWith(
                                      fontSize: 13,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.secondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // 👇 Video Call Button
                      if (appointment.type == "Video") ...[
                        const SizedBox(height: 10),
                        isAvailable
                            ? CustomButton(
                                text: "Join Video Call",
                                backgroundColor: Theme.of(context).primaryColor,
                                textColor: Colors.white,
                                icon: const Icon(
                                  Icons.videocam,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  Navigator.pushNamed(
                                    context,
                                    AppRoutes.videoCall,
                                    arguments: appointmentEnd,
                                  );
                                },
                              )
                            : CustomButton(
                                text:
                                    "Available at ${DateFormat.jm().format(appointmentDateTime)}",
                                backgroundColor: Colors.grey,
                                textColor: Colors.white,
                                icon: const Icon(
                                  Icons.lock_clock,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Video call will be available only at the scheduled time.",
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ],
                    ],
                  ),
                );
              },
            ),
    );
  }
}
