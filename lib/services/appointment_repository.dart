// services/appointment_repository.dart
import '../models/appointment_model.dart';

class AppointmentRepository {
  static final List<AppointmentModel> _appointments = [];

  static List<AppointmentModel> get appointments => _appointments;

  static void addAppointment(AppointmentModel appointment) {
    _appointments.add(appointment);
  }
}
