import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:wellbeing_doctor/models/doctor_model.dart';
import 'package:wellbeing_doctor/widgets/custom_appbar.dart';
import '../appointment_booking/appointment_booking_screen.dart';
import '../../widgets/doctor_card.dart';

class DoctorListScreen extends StatefulWidget {
  final String specialization;
  final String consultationType;

  const DoctorListScreen({
    super.key,
    required this.specialization,
    required this.consultationType,
  });

  @override
  State<DoctorListScreen> createState() => _DoctorListScreenState();
}

class _DoctorListScreenState extends State<DoctorListScreen> {
  List<Doctor> doctors = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchDoctors();
  }

  Future<void> fetchDoctors() async {
    try {
      var uri = Uri.parse(
        'http://192.168.1.43:5000/api/doctor/by-specialization?specialization=${widget.specialization}',
      );

      var response = await http.get(uri);

      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);
        setState(() {
          doctors = data.map((json) => Doctor.fromJson(json)).toList();
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Failed to load doctors')));
      }
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: CustomAppBar(title: '${widget.specialization} Specialists'),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : doctors.isEmpty
          ? Center(
              child: Text(
                "No ${widget.specialization} specialists found",
                style: theme.textTheme.bodyMedium,
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: doctors.length,
              itemBuilder: (context, index) {
                final doctor = doctors[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: DoctorCard(
                    name: doctor.name,
                    degree: doctor.degree,
                    specialization: doctor.specialization,
                    experience: doctor.experience,
                    fee: doctor.fee,
                    imageUrl: doctor.image,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AppointmentBookingScreen(
                            doctor: doctor,
                            consultationType: widget.consultationType,
                          ),
                        ),
                        // ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
