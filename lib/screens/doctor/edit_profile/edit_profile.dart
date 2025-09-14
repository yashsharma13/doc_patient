// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:path/path.dart' as path;
// import 'package:http/http.dart' as http;
// import 'package:http_parser/http_parser.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:wellbeing_doctor/screens/doctor/dr_setting/dr_setting.dart';
// import 'package:wellbeing_doctor/widgets/custom_button.dart';
// import 'package:wellbeing_doctor/widgets/custom_text_field.dart';

// class DoctorProfilePage extends StatefulWidget {
//   const DoctorProfilePage({super.key});

//   @override
//   State<DoctorProfilePage> createState() => _DoctorProfilePageState();
// }

// class _DoctorProfilePageState extends State<DoctorProfilePage> {
//   final TextEditingController degreeController = TextEditingController();
//   final TextEditingController experienceController = TextEditingController();
//   final TextEditingController feeController = TextEditingController();

//   XFile? profileImage; // Selected image
//   ImageProvider? imageProvider; // MemoryImage or NetworkImage
//   bool isLoading = false;

//   final ImagePicker _picker = ImagePicker();

//   @override
//   void initState() {
//     super.initState();
//     _loadProfile(); // Fetch profile from backend
//   }

//   // Fetch profile data from backend
//   Future<void> _loadProfile() async {
//     setState(() => isLoading = true);
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final token = prefs.getString('token');

//       if (token == null) {
//         print('User not logged in');
//         return;
//       }

//       var uri = Uri.parse('http://localhost:5000/api/doctor/profile');
//       var response = await http.get(
//         uri,
//         headers: {'Authorization': 'Bearer $token'},
//       );

//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);
//         setState(() {
//           degreeController.text = data['degree'] ?? '';
//           experienceController.text = data['experience']?.toString() ?? '';
//           feeController.text = data['fee']?.toString() ?? '';
//           if (data['image'] != null) {
//             imageProvider = NetworkImage(
//               'http://localhost:5000${data['image']}',
//             );
//           }
//         });
//       } else {
//         print(
//           'Failed to load profile: ${response.statusCode} ${response.body}',
//         );
//       }
//     } catch (e) {
//       print('Failed to load profile: $e');
//     } finally {
//       setState(() => isLoading = false);
//     }
//   }

//   // Pick image from gallery
//   Future<void> _pickImage() async {
//     try {
//       final XFile? image = await _picker.pickImage(
//         source: ImageSource.gallery,
//         imageQuality: 80,
//       );
//       if (image != null) {
//         if (kIsWeb) {
//           final bytes = await image.readAsBytes();
//           setState(() {
//             profileImage = image;
//             imageProvider = MemoryImage(bytes);
//           });
//         } else {
//           setState(() {
//             profileImage = image;
//             imageProvider = FileImage(File(image.path));
//           });
//         }
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Failed to pick image: $e')));
//     }
//   }

//   // Submit profile data
//   Future<void> _handleSubmit() async {
//     if (degreeController.text.isEmpty ||
//         experienceController.text.isEmpty ||
//         feeController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please complete all fields')),
//       );
//       return;
//     }

//     setState(() => isLoading = true);

//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final token = prefs.getString('token');
//       if (token == null) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(const SnackBar(content: Text('User not logged in')));
//         return;
//       }

//       var uri = Uri.parse('http://localhost:5000/api/doctor/complete-profile');
//       var request = http.MultipartRequest('POST', uri);

//       // Add Authorization header
//       request.headers['Authorization'] = 'Bearer $token';

//       // Add text fields
//       request.fields['degree'] = degreeController.text;
//       request.fields['experience'] = experienceController.text.replaceAll(
//         RegExp(r'[^0-9]'),
//         '',
//       );
//       request.fields['fee'] = feeController.text.replaceAll(
//         RegExp(r'[^0-9]'),
//         '',
//       );

//       // Add image if selected
//       if (profileImage != null) {
//         if (kIsWeb) {
//           final bytes = await profileImage!.readAsBytes();
//           String ext = profileImage!.name.split('.').last.toLowerCase();
//           String mimeType = ext == 'png'
//               ? 'png'
//               : ext == 'gif'
//               ? 'gif'
//               : 'jpeg';
//           request.files.add(
//             http.MultipartFile.fromBytes(
//               'profileImage',
//               bytes,
//               filename: profileImage!.name,
//               contentType: MediaType('image', mimeType),
//             ),
//           );
//         } else {
//           request.files.add(
//             await http.MultipartFile.fromPath(
//               'profileImage',
//               profileImage!.path,
//               filename: path.basename(profileImage!.path),
//             ),
//           );
//         }
//       }

//       // Send request
//       var streamedResponse = await request.send();
//       var responseString = await streamedResponse.stream.bytesToString();
//       var responseData = jsonDecode(responseString);

//       if (streamedResponse.statusCode == 200 ||
//           streamedResponse.statusCode == 201) {
//         if (!mounted) return;

//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               responseData['message'] ?? 'Profile completed successfully',
//             ),
//           ),
//         );

//         // Navigate to dashboard after a short delay
//         Future.delayed(const Duration(milliseconds: 500), () {
//           if (!mounted) return;
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => DoctorSettingsPage()),
//           );
//         });
//       } else {
//         if (!mounted) return;
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               responseData['message'] ?? 'Failed to complete profile',
//             ),
//           ),
//         );
//       }
//     } catch (e) {
//       if (!mounted) return;
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Error: $e')));
//     } finally {
//       if (mounted) setState(() => isLoading = false);
//     }
//   }

//   @override
//   void dispose() {
//     degreeController.dispose();
//     experienceController.dispose();
//     feeController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Complete Your Profile'),
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: isLoading
//             ? const Center(child: CircularProgressIndicator())
//             : Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 24,
//                   vertical: 16,
//                 ),
//                 child: ListView(
//                   children: [
//                     GestureDetector(
//                       onTap: _pickImage,
//                       child: CircleAvatar(
//                         radius: 50,
//                         backgroundImage:
//                             imageProvider ??
//                             const AssetImage('assets/images/doctor.jpg'),
//                         child: imageProvider == null
//                             ? const Icon(
//                                 Icons.camera_alt,
//                                 size: 30,
//                                 color: Colors.white,
//                               )
//                             : null,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     CustomTextField(
//                       controller: degreeController,
//                       label: 'Degree',
//                       hintText: 'Enter your degree (e.g., MBBS, MD)',
//                     ),
//                     const SizedBox(height: 16),
//                     CustomTextField(
//                       controller: experienceController,
//                       label: 'Experience (years)',
//                       hintText: 'Enter your experience in years',
//                       keyboardType: TextInputType.number,
//                     ),
//                     const SizedBox(height: 16),
//                     CustomTextField(
//                       controller: feeController,
//                       label: 'Consultation Fee',
//                       hintText: 'Enter your fee',
//                       keyboardType: TextInputType.number,
//                     ),
//                     const SizedBox(height: 30),
//                     CustomButton(
//                       text: 'Complete Profile',
//                       onPressed: _handleSubmit,
//                       isLoading: isLoading,
//                     ),
//                   ],
//                 ),
//               ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:wellbeing_doctor/controllers/doctor_profile_controller.dart';
// import 'package:wellbeing_doctor/screens/doctor/dr_setting/dr_setting.dart';
// import '../../../widgets/custom_button.dart';
// import '../../../widgets/custom_text_field.dart';

// class DoctorProfilePage extends StatelessWidget {
//   const DoctorProfilePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => DoctorController()..loadProfile(),
//       child: Consumer<DoctorController>(
//         builder: (context, controller, _) {
//           return Scaffold(
//             appBar: AppBar(title: const Text("Complete Profile")),
//             body: controller.isLoading
//                 ? const Center(child: CircularProgressIndicator())
//                 : Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: ListView(
//                       children: [
//                         if (controller.doctor?.image != null)
//                           CircleAvatar(
//                             radius: 50,
//                             backgroundImage: NetworkImage(
//                               controller.doctor!.image,
//                             ),
//                           ),
//                         const SizedBox(height: 20),
//                         CustomTextField(
//                           controller: controller.degreeController,
//                           label: "Degree",
//                           hintText: "Enter your degree",
//                         ),
//                         const SizedBox(height: 16),
//                         CustomTextField(
//                           controller: controller.experienceController,
//                           label: "Experience",
//                           hintText: "Enter years of experience",
//                           keyboardType: TextInputType.number,
//                         ),
//                         const SizedBox(height: 16),
//                         CustomTextField(
//                           controller: controller.feeController,
//                           label: "Fee",
//                           hintText: "Enter consultation fee",
//                           keyboardType: TextInputType.number,
//                         ),
//                         const SizedBox(height: 30),

//                         CustomButton(
//                           text: "Submit",
//                           isLoading: controller.isLoading,
//                           onPressed: () async {
//                             final msg = await controller.submitProfile();
//                             ScaffoldMessenger.of(
//                               context,
//                             ).showSnackBar(SnackBar(content: Text(msg)));

//                             if (msg == "Profile updated successfully") {
//                               Navigator.pushReplacement(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => DoctorSettingsPage(),
//                                 ),
//                               );
//                             }
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//           );
//         },
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:wellbeing_doctor/controllers/doctor_profile_controller.dart';
// import 'package:wellbeing_doctor/screens/doctor/dr_setting/dr_setting.dart';
// import '../../../widgets/custom_button.dart';
// import '../../../widgets/custom_text_field.dart';

// class DoctorProfilePage extends StatelessWidget {
//   const DoctorProfilePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => DoctorController()..loadProfile(),
//       child: Consumer<DoctorController>(
//         builder: (context, controller, _) {
//           return Scaffold(
//             appBar: AppBar(title: const Text("Complete Profile")),
//             body: controller.isLoading
//                 ? const Center(child: CircularProgressIndicator())
//                 : Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: ListView(
//                       children: [
//                         // 🟢 Image Picker UI
//                         GestureDetector(
//                           onTap: () async {
//                             await controller
//                                 .pickImage(); // <- call controller method
//                           },
//                           child: CircleAvatar(
//                             radius: 50,
//                             backgroundImage:
//                                 controller.imageProvider ??
//                                 (controller.doctor?.image != null
//                                         ? NetworkImage(controller.doctor!.image)
//                                         : const AssetImage(
//                                             'assets/images/doctor.jpg',
//                                           ))
//                                     as ImageProvider,
//                             child:
//                                 controller.imageProvider == null &&
//                                     controller.doctor?.image == null
//                                 ? const Icon(
//                                     Icons.camera_alt,
//                                     size: 30,
//                                     color: Colors.white,
//                                   )
//                                 : null,
//                           ),
//                         ),

//                         const SizedBox(height: 20),
//                         CustomTextField(
//                           controller: controller.degreeController,
//                           label: "Degree",
//                           hintText: "Enter your degree",
//                         ),
//                         const SizedBox(height: 16),
//                         CustomTextField(
//                           controller: controller.experienceController,
//                           label: "Experience",
//                           hintText: "Enter years of experience",
//                           keyboardType: TextInputType.number,
//                         ),
//                         const SizedBox(height: 16),
//                         CustomTextField(
//                           controller: controller.feeController,
//                           label: "Fee",
//                           hintText: "Enter consultation fee",
//                           keyboardType: TextInputType.number,
//                         ),
//                         const SizedBox(height: 30),

//                         CustomButton(
//                           text: "Submit",
//                           isLoading: controller.isLoading,
//                           onPressed: () async {
//                             final msg = await controller.submitProfile();
//                             ScaffoldMessenger.of(
//                               context,
//                             ).showSnackBar(SnackBar(content: Text(msg)));

//                             if (msg == "Profile updated successfully") {
//                               Navigator.pushReplacement(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => DoctorSettingsPage(),
//                                 ),
//                               );
//                             }
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wellbeing_doctor/controllers/doctor_profile_controller.dart';
import 'package:wellbeing_doctor/screens/doctor/dr_setting/dr_setting.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_field.dart';

class DoctorProfilePage extends StatelessWidget {
  const DoctorProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DoctorController()..loadProfile(),
      child: Consumer<DoctorController>(
        builder: (context, controller, _) {
          return Scaffold(
            appBar: AppBar(title: const Text("Complete Profile")),
            body: controller.isLoading
                ? const Center(child: CircularProgressIndicator())
                : Padding(
                    padding: const EdgeInsets.all(16),
                    child: ListView(
                      children: [
                        // 🟢 Image Picker UI
                        GestureDetector(
                          onTap: () async {
                            await controller.pickImage();
                          },
                          child: CircleAvatar(
                            radius: 50,
                            backgroundImage:
                                controller.imageProvider ??
                                (controller.doctor?.image != null
                                    ? NetworkImage(controller.doctor!.image)
                                    : const AssetImage(
                                            'assets/images/doctor.jpg',
                                          )
                                          as ImageProvider),
                            child:
                                controller.imageProvider == null &&
                                    controller.doctor?.image == null
                                ? const Icon(
                                    Icons.camera_alt,
                                    size: 30,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                        ),

                        const SizedBox(height: 20),
                        CustomTextField(
                          controller: controller.degreeController,
                          label: "Degree",
                          hintText: "Enter your degree",
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          controller: controller.experienceController,
                          label: "Experience",
                          hintText: "Enter years of experience",
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          controller: controller.feeController,
                          label: "Fee",
                          hintText: "Enter consultation fee",
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 30),

                        CustomButton(
                          text: "Submit",
                          isLoading: controller.isLoading,
                          onPressed: () async {
                            final msg = await controller.submitProfile();
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(SnackBar(content: Text(msg)));

                            if (msg == "Profile updated successfully" ||
                                msg == "Profile created successfully") {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DoctorSettingsPage(),
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
          );
        },
      ),
    );
  }
}
