class InternshipModel {
  final String id;
  final String companyId;
  final String companyName;
  final String title;
  final String description;
  final String requirements;
  final String location;
  final int duration; // in months
  final int quota;
  final int applicants;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime createdAt;
  final bool isActive;

  InternshipModel({
    required this.id,
    required this.companyId,
    required this.companyName,
    required this.title,
    required this.description,
    required this.requirements,
    required this.location,
    required this.duration,
    required this.quota,
    this.applicants = 0,
    required this.startDate,
    required this.endDate,
    required this.createdAt,
    this.isActive = true,
  });

  factory InternshipModel.fromMap(Map<String, dynamic> map, String id) {
    return InternshipModel(
      id: id,
      companyId: map['companyId'] ?? '',
      companyName: map['companyName'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      requirements: map['requirements'] ?? '',
      location: map['location'] ?? '',
      duration: map['duration'] ?? 0,
      quota: map['quota'] ?? 0,
      applicants: map['applicants'] ?? 0,
      startDate: map['startDate']?.toDate() ?? DateTime.now(),
      endDate: map['endDate']?.toDate() ?? DateTime.now(),
      createdAt: map['createdAt']?.toDate() ?? DateTime.now(),
      isActive: map['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'companyId': companyId,
      'companyName': companyName,
      'title': title,
      'description': description,
      'requirements': requirements,
      'location': location,
      'duration': duration,
      'quota': quota,
      'applicants': applicants,
      'startDate': startDate,
      'endDate': endDate,
      'createdAt': createdAt,
      'isActive': isActive,
    };
  }
}
