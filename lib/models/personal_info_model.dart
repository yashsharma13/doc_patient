class PersonalInfoModel {
  final String name;
  final String email;
  final String gender;
  final DateTime dob;
  final String country;
  final String password;
  final String? specialization;
  final String role; // <-- bas final rakho

  PersonalInfoModel({
    required this.name,
    required this.email,
    required this.gender,
    required this.dob,
    required this.country,
    required this.password,
    this.specialization,
    required this.role,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "email": email,
      "password": password,
      "role": role,
      "gender": gender,
      "dob": dob.toIso8601String(),
      "country": country,
      "specialization": specialization,
    };
  }
}
