import 'package:flutter/material.dart';
import 'package:wellbeing_doctor/screens/verification_underway/v_u_page.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/page_header.dart';
import '../../widgets/verification_card.dart';

class IdentityVerification extends StatefulWidget {
  const IdentityVerification({super.key});

  @override
  State<IdentityVerification> createState() => _IdentityVerificationState();
}

class _IdentityVerificationState extends State<IdentityVerification> {
  bool selfieUploaded = true;
  bool qualificationUploaded = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBFD),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const PageHeader(
                        title: 'Identity\nVerification',
                        subtitle:
                            'Your information will be shared with our Medical Expert team for identity verification.',
                      ),
                      const SizedBox(height: 15),
                      const VerificationCard(
                        title: 'Identification Selfie',
                        subtitle:
                            'A recent photo of yourself used for identification and verification purposes.',
                        backgroundColor: Color(0xFFFFF8F2),
                        borderColor: Color(0xFFE5D4C0),
                        iconColor: Color(0xFFB99B72),
                      ),
                      const VerificationCard(
                        title: 'Proof of Qualification(s)',
                        subtitle:
                            'Any official document that verifies your professional qualifications and expertise.',
                        backgroundColor: Color(0xFFF0FAF7),
                        borderColor: Color(0xFFBFE7DC),
                        iconColor: Color(0xFF7BB29B),
                      ),
                      const Spacer(), // Pushes button to bottom
                      CustomButton(
                        text: 'Continue',
                        textColor: Colors.white,
                        onPressed: () {
                          // Navigate or perform next action
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const VerificationUnderway(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
