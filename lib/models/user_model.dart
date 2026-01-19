class UserModel {
  final String id;
  final String email;
  final String name;
  final String role; // 'student', 'admin', 'company'
  final String? phone;
  final String? school;
  final String? major;
  final String? grade;
  final String? address;
  final String? photoUrl;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.phone,
    this.school,
    this.major,
    this.grade,
    this.address,
    this.photoUrl,
    required this.createdAt,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String id) {
    return UserModel(
      id: id,
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      role: map['role'] ?? 'student',
      phone: map['phone'],
      school: map['school'],
      major: map['major'],
      grade: map['grade'],
      address: map['address'],
      photoUrl: map['photoUrl'],
      createdAt: map['createdAt']?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'role': role,
      'phone': phone,
      'school': school,
      'major': major,
      'grade': grade,
      'address': address,
      'photoUrl': photoUrl,
      'createdAt': createdAt,
    };
  }
}
