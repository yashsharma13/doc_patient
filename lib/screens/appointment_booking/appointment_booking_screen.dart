import 'package:flutter/material.dart';
import 'package:wellbeing_doctor/models/doctor_model.dart';
import 'package:wellbeing_doctor/services/appointment_service.dart';
import 'package:wellbeing_doctor/services/notification_service.dart';
import 'package:wellbeing_doctor/widgets/custom_appbar.dart';
import '../../widgets/custom_button.dart';
import '../booking_confirmation/booking_confirmation_screen.dart';
import 'doctor_image.dart';
import 'doctor_info.dart';
import 'section_title.dart';
import 'slot_chip.dart';

class AppointmentBookingScreen extends StatefulWidget {
  final Doctor doctor;
  final String consultationType;

  const AppointmentBookingScreen({
    super.key,
    required this.doctor,
    required this.consultationType,
  });

  @override
  State<AppointmentBookingScreen> createState() =>
      _AppointmentBookingScreenState();
}

class _AppointmentBookingScreenState extends State<AppointmentBookingScreen> {
  DateTime selectedDate = DateTime.now();
  String? selectedTime;
  bool _saving = false;

  final List<String> availableTimes = const [
    "10:00 AM",
    "10:55 AM",
    "11:30 AM",
    "11:45 AM",
    "12:00 PM",
    "12:07 PM",
    "12:55 PM",
    "1:10 PM",
    "2:00 PM",
    "3:15 PM",
    "4:00 PM",
    "6:00 PM",
  ];

  Doctor get doctor => widget.doctor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: CustomAppBar(title: "Book Appointment", showBack: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DoctorImage(imageUrl: doctor.image),
            const SizedBox(height: 12),
            DoctorInfo(
              name: doctor.name,
              degree: doctor.degree,
              specialization: doctor.specialization,
              experience: doctor.experience,
              fee: doctor.fee,
            ),
            const SizedBox(height: 20),
            SectionTitle(title: "Select Date"),
            const SizedBox(height: 8),
            InkWell(
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 30)),
                );
                if (picked != null) {
                  setState(() => selectedDate = picked);
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: theme.dividerColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ),
            const SizedBox(height: 20),
            SectionTitle(title: "Select Time"),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: availableTimes.map((time) {
                final isSelected = selectedTime == time;
                return GestureDetector(
                  onTap: () => setState(() => selectedTime = time),
                  child: SlotChip(time: time, isSelected: isSelected),
                );
              }).toList(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: CustomButton(
          text: _saving ? "Booking..." : "Confirm Booking",
          onPressed: () async {
            if (_saving) return;
            if (selectedTime == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Please select a time")),
              );
              return;
            }

            setState(() => _saving = true);
            try {
              // 🔹 Convert selectedTime -> hour + minute
              int hour = int.parse(selectedTime!.split(":")[0]);
              int minute = int.parse(selectedTime!.split(":")[1].split(" ")[0]);
              String period = selectedTime!.split(" ")[1]; // AM/PM
              if (period == "PM" && hour != 12) hour += 12;
              if (period == "AM" && hour == 12) hour = 0;

              // 🔹 Combine date + time (LOCAL)
              final appointmentDateTime = DateTime(
                selectedDate.year,
                selectedDate.month,
                selectedDate.day,
                hour,
                minute,
              );

              // 🔹 Send combined datetime
              await AppointmentService.createAppointment(
                doctorId: doctor.id,
                date: appointmentDateTime,
                time: selectedTime!,
                consultationType: widget.consultationType,
              );

              // 🔔 Instant notification
              NotificationService.showInstantNotification(doctor.name);

              // 🔔 Reminder notification 5 min before
              NotificationService.scheduleReminderNotification(
                appointmentDateTime,
                doctor.name,
              );

              if (!mounted) return;
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookingConfirmationScreen(
                    name: doctor.name,
                    degree: doctor.degree,
                    specialization: doctor.specialization,
                    imageUrl: doctor.image,
                    selectedDate: appointmentDateTime, // fixed
                    selectedTime: selectedTime!,
                    consultationType: widget.consultationType,
                  ),
                ),
              );
            } catch (e) {
              if (!mounted) return;
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(e.toString())));
            } finally {
              if (mounted) setState(() => _saving = false);
            }
          },
        ),
      ),
    );
  }
}
