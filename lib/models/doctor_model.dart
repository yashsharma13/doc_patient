class Doctor {
  final String id;
  final String name;
  final String degree;
  final String specialization;
  final int experience;
  final int fee;
  final String image;

  Doctor({
    required this.id,
    required this.name,
    required this.degree,
    required this.specialization,
    required this.experience,
    required this.fee,
    required this.image,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'] ?? '',
      name: json['name'] ?? 'Unknown',
      degree: json['degree'] ?? '',
      specialization: json['specialization'] ?? 'General',
      experience: json['experience'] != null
          ? (json['experience'] is int
                ? json['experience']
                : int.tryParse(json['experience'].toString()) ?? 0)
          : 0,
      fee: json['fee'] != null
          ? (json['fee'] is int
                ? json['fee']
                : int.tryParse(json['fee'].toString()) ?? 0)
          : 0,
      image: json['image'] != null && json['image'] != ''
          ? 'http://192.168.1.43:5000${json['image']}'
          : 'http://192.168.1.43:5000/images/default.jpg',
    );
  }
}
