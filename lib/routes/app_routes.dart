// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:wellbeing_doctor/screens/doctor/doctor_dashboard/doctor_dashboard.dart';
// import 'package:wellbeing_doctor/screens/login/login.dart';
// import 'package:wellbeing_doctor/screens/personal_screen/personal_information.dart';
// import 'package:wellbeing_doctor/screens/professional_speciality/professional_speciality.dart';
// import 'package:wellbeing_doctor/screens/splash/splash_screen.dart';
// import 'package:wellbeing_doctor/screens/tracking/trackearning_page.dart';
// import 'package:wellbeing_doctor/widgets/role_selection.dart';
// import 'package:wellbeing_doctor/screens/coordinate/coordinate_page.dart';
// import 'package:wellbeing_doctor/screens/stay_connected/stay_connected.dart';

// /// Encrypts the route name using Base64 encoding
// String encryptRoute(String routeName) {
//   return base64UrlEncode(utf8.encode(routeName));
// }

// class AppRoutes {
//   // Encrypted Route Names
//   static final String splashScreen = encryptRoute('splash-screen');
//   static final String coordinateAppointment = encryptRoute(
//     'coordinate-appointment',
//   );
//   static final String trackEarning = encryptRoute('track-earning');
//   static final String stayConnected = encryptRoute('stay-connected');
//   static final String roleSelection = encryptRoute('role-selection');
//   static final String personalInformation = encryptRoute(
//     'personal-information',
//   );

//   static final String login = encryptRoute('login');
//   static final String doctorDashboard = encryptRoute('doctor-dashboard');
//   static final String patientDashboard = encryptRoute('patient-dashboard');

//   // Routes Map
//   static Map<String, WidgetBuilder> routes = {
//     splashScreen: (context) => const SplashScreen(),
//     coordinateAppointment: (context) => const CoordinateAppointmentPage(),
//     trackEarning: (context) => const TrackEarningPage(),
//     stayConnected: (context) => const StayConnected(),
//     roleSelection: (context) => const RoleSelectionScreen(),
//     login: (context) => const LoginPage(),

//     doctorDashboard: (context) => const DoctorDashboardPage(
//       doctorName: 'Umesh Meena',
//       specialization: 'Cardiology',
//       country: 'India',
//     ),

//     patientDashboard: (context) => const ProfessionalSpeciality(),

//     personalInformation: (context) {
//       final args = ModalRoute.of(context)?.settings.arguments as String?;
//       if (args == null || args.isEmpty) {
//         return const RoleSelectionScreen();
//       }
//       return PersonalInformationPage(role: args);
//     },
//   };
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:wellbeing_doctor/screens/doctor/doctor_dashboard/doctor_dashboard.dart';
import 'package:wellbeing_doctor/screens/login/login.dart';
import 'package:wellbeing_doctor/screens/personal_screen/personal_information.dart';
import 'package:wellbeing_doctor/screens/professional_speciality/professional_speciality.dart';
import 'package:wellbeing_doctor/screens/splash/splash_screen.dart';
import 'package:wellbeing_doctor/screens/tracking/trackearning_page.dart';
import 'package:wellbeing_doctor/widgets/role_selection.dart';
import 'package:wellbeing_doctor/screens/coordinate/coordinate_page.dart';
import 'package:wellbeing_doctor/screens/stay_connected/stay_connected.dart';
import 'package:wellbeing_doctor/screens/appointment_details/appointment_details_screen.dart';
import 'package:wellbeing_doctor/screens/my_appointments/my_appointments_screen.dart';
import 'package:wellbeing_doctor/widgets/video_call_screen.dart';
import 'package:wellbeing_doctor/models/appointment_model.dart';

/// Encrypts the route name using Base64 encoding
String encryptRoute(String routeName) {
  return base64UrlEncode(utf8.encode(routeName));
}

class AppRoutes {
  // Encrypted Route Names
  static final String splashScreen = encryptRoute('splash-screen');
  static final String coordinateAppointment = encryptRoute(
    'coordinate-appointment',
  );
  static final String trackEarning = encryptRoute('track-earning');
  static final String stayConnected = encryptRoute('stay-connected');
  static final String roleSelection = encryptRoute('role-selection');
  static final String personalInformation = encryptRoute(
    'personal-information',
  );
  static final String login = encryptRoute('login');
  static final String doctorDashboard = encryptRoute('doctor-dashboard');
  static final String patientDashboard = encryptRoute('patient-dashboard');

  // New Routes 👇
  static final String myAppointments = encryptRoute('my-appointments');
  static final String appointmentDetails = encryptRoute('appointment-details');
  static final String videoCall = encryptRoute('video-call');

  // Routes Map
  static Map<String, WidgetBuilder> routes = {
    splashScreen: (context) => const SplashScreen(),
    coordinateAppointment: (context) => const CoordinateAppointmentPage(),
    trackEarning: (context) => const TrackEarningPage(),
    stayConnected: (context) => const StayConnected(),
    roleSelection: (context) => const RoleSelectionScreen(),
    login: (context) => const LoginPage(),

    doctorDashboard: (context) => const DoctorDashboardPage(
      doctorName: 'Umesh Meena',
      specialization: 'Cardiology',
      country: 'India',
    ),

    patientDashboard: (context) => const ProfessionalSpeciality(),

    personalInformation: (context) {
      final args = ModalRoute.of(context)?.settings.arguments as String?;
      if (args == null || args.isEmpty) {
        return const RoleSelectionScreen();
      }
      return PersonalInformationPage(role: args);
    },

    // New Screens 👇
    myAppointments: (context) => const MyAppointmentsScreen(),

    appointmentDetails: (context) {
      final args =
          ModalRoute.of(context)?.settings.arguments as AppointmentModel?;
      if (args == null) {
        return const MyAppointmentsScreen();
      }
      return AppointmentDetailsScreen(appointment: args);
    },

    videoCall: (context) {
      final args = ModalRoute.of(context)?.settings.arguments as DateTime?;
      if (args == null) {
        return const MyAppointmentsScreen();
      }
      return VideoCallScreen(endTime: args);
    },
  };
}
