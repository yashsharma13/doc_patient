import 'package:flutter/material.dart';
import 'package:wellbeing_doctor/widgets/custom_appbar.dart';
import '../../models/appointment_model.dart';
import '../../services/appointment_repository.dart';
import '../../widgets/custom_button.dart';
import '../my_appointments/my_appointments_screen.dart';

class BookingConfirmationScreen extends StatelessWidget {
  final String name;
  final String degree;
  final String specialization;
  final String imageUrl;
  final DateTime selectedDate;
  final String selectedTime;
  final String consultationType;

  const BookingConfirmationScreen({
    super.key,
    required this.name,
    required this.degree,
    required this.specialization,
    required this.imageUrl,
    required this.selectedDate,
    required this.selectedTime,
    required this.consultationType,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor, // ✅ theme-based bg

      appBar: const CustomAppBar(title: "Booking Confirmed"),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle,
              color: theme.colorScheme.primary,
              size: 80,
            ), // ✅ theme color
            const SizedBox(height: 20),
            Text(
              "Your appointment is confirmed!",
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "You will receive a reminder before your appointment.",
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.hintColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // Doctor Details Card
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.cardColor, // ✅ theme card color
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: theme.shadowColor.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      imageUrl,
                      height: 70,
                      width: 70,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          degree,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.hintColor,
                          ),
                        ),
                        Text(
                          specialization,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.hintColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Appointment Date & Time
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.calendar_today,
                  size: 18,
                  color: theme.colorScheme.secondary,
                ),
                const SizedBox(width: 6),
                Text(
                  "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(width: 20),
                Icon(
                  Icons.access_time,
                  size: 18,
                  color: theme.colorScheme.secondary,
                ),
                const SizedBox(width: 6),
                Text(selectedTime, style: theme.textTheme.bodyMedium),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              "Type: $consultationType",
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.hintColor,
              ),
            ),

            const SizedBox(height: 40),

            // Done Button
            CustomButton(
              text: "Done",
              onPressed: () {
                AppointmentRepository.addAppointment(
                  AppointmentModel(
                    name: name,
                    specialization: specialization,
                    imageUrl: imageUrl,
                    date: selectedDate,
                    time: selectedTime,
                    type: consultationType,
                  ),
                );

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MyAppointmentsScreen(),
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
