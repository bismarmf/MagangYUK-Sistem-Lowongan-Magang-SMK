class ApplicationModel {
  final String id;
  final String studentId;
  final String studentName;
  final String studentEmail;
  final String internshipId;
  final String internshipTitle;
  final String companyId;
  final String companyName;
  final String status; // 'pending', 'approved', 'rejected', 'completed'
  final String? coverLetter;
  final String? cvUrl;
  final String? certificateUrl;
  final String? transcriptUrl;
  final String? adminNotes;
  final DateTime appliedAt;
  final DateTime? reviewedAt;

  ApplicationModel({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.studentEmail,
    required this.internshipId,
    required this.internshipTitle,
    required this.companyId,
    required this.companyName,
    this.status = 'pending',
    this.coverLetter,
    this.cvUrl,
    this.certificateUrl,
    this.transcriptUrl,
    this.adminNotes,
    required this.appliedAt,
    this.reviewedAt,
  });

  factory ApplicationModel.fromMap(Map<String, dynamic> map, String id) {
    return ApplicationModel(
      id: id,
      studentId: map['studentId'] ?? '',
      studentName: map['studentName'] ?? '',
      studentEmail: map['studentEmail'] ?? '',
      internshipId: map['internshipId'] ?? '',
      internshipTitle: map['internshipTitle'] ?? '',
      companyId: map['companyId'] ?? '',
      companyName: map['companyName'] ?? '',
      status: map['status'] ?? 'pending',
      coverLetter: map['coverLetter'],
      cvUrl: map['cvUrl'],
      certificateUrl: map['certificateUrl'],
      transcriptUrl: map['transcriptUrl'],
      adminNotes: map['adminNotes'],
      appliedAt: map['appliedAt']?.toDate() ?? DateTime.now(),
      reviewedAt: map['reviewedAt']?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'studentId': studentId,
      'studentName': studentName,
      'studentEmail': studentEmail,
      'internshipId': internshipId,
      'internshipTitle': internshipTitle,
      'companyId': companyId,
      'companyName': companyName,
      'status': status,
      'coverLetter': coverLetter,
      'cvUrl': cvUrl,
      'certificateUrl': certificateUrl,
      'transcriptUrl': transcriptUrl,
      'adminNotes': adminNotes,
      'appliedAt': appliedAt,
      'reviewedAt': reviewedAt,
    };
  }
}
