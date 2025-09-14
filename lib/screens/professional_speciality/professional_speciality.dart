import 'package:flutter/material.dart';
import 'package:wellbeing_doctor/constants/app_colors.dart';
import 'package:wellbeing_doctor/data/specialities.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/page_header.dart';
import '../../widgets/speciality_grid.dart';
import '../../widgets/sidebar.dart';
import '../consultation_type_screen/consultation_screen.dart';

class ProfessionalSpeciality extends StatefulWidget {
  const ProfessionalSpeciality({super.key});

  @override
  State<ProfessionalSpeciality> createState() => _ProfessionalSpecialityState();
}

class _ProfessionalSpecialityState extends State<ProfessionalSpeciality> {
  String? selectedSpeciality;

  void _onSpecialityTap(String label) {
    setState(() {
      selectedSpeciality = label;
    });
  }

  void _handleContinue() {
    if (selectedSpeciality != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ConsultationTypeScreen(specialization: selectedSpeciality!),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a speciality first')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      endDrawer: const SideBar(),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        elevation: 0,
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PageHeader(
                title: 'Professional\nSpecialty',
                subtitle:
                    'Select your area of expertise to match with the right patients.',
              ),
              Expanded(
                child: SpecialityGrid(
                  specialities: specialities,
                  selected: selectedSpeciality,
                  onSelect: _onSpecialityTap,
                ),
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Continue',
                textColor: AppColors.buttonTextColor,
                onPressed: selectedSpeciality != null
                    ? _handleContinue
                    : null, // disable if null
                backgroundColor: selectedSpeciality != null
                    ? Theme.of(context).primaryColor
                    : Colors.grey, // disabled color
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
