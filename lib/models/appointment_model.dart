// models/appointment_model.dart
class AppointmentModel {
  final String name;
  final String specialization;
  final String imageUrl;
  final DateTime date;
  final String time;
  final String type; // 👈 In-clinic ya Video

  AppointmentModel({
    required this.name,
    required this.specialization,
    required this.imageUrl,
    required this.date,
    required this.time,
    required this.type,
  });
}
