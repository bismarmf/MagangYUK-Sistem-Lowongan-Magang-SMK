import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/internship_model.dart';
import '../models/application_model.dart';
import '../models/company_model.dart';
import '../models/dashboard_stats_model.dart';

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ==================== INTERNSHIP OPERATIONS ====================

  // Create internship
  Future<String> createInternship(InternshipModel internship) async {
    try {
      DocumentReference doc = await _firestore
          .collection('internships')
          .add(internship.toMap());
      return doc.id;
    } catch (e) {
      print('Error creating internship: $e');
      rethrow;
    }
  }

  // Get all active internships
  Stream<List<InternshipModel>> getActiveInternships() {
    return _firestore
        .collection('internships')
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
          final docs = snapshot.docs
              .map((doc) => InternshipModel.fromMap(doc.data(), doc.id))
              .toList();
          // Sort by createdAt descending di client side
          docs.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return docs;
        });
  }

  // Get internships by company
  Stream<List<InternshipModel>> getInternshipsByCompany(String companyId) {
    return _firestore
        .collection('internships')
        .where('companyId', isEqualTo: companyId)
        .snapshots()
        .map((snapshot) {
          final docs = snapshot.docs
              .map((doc) => InternshipModel.fromMap(doc.data(), doc.id))
              .toList();
          docs.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return docs;
        });
  }

  // Get internship by ID
  Future<InternshipModel?> getInternshipById(String id) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection('internships')
          .doc(id)
          .get();
      if (doc.exists) {
        return InternshipModel.fromMap(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );
      }
      return null;
    } catch (e) {
      print('Error getting internship: $e');
      return null;
    }
  }

  // Update internship
  Future<void> updateInternship(String id, Map<String, dynamic> updates) async {
    try {
      await _firestore.collection('internships').doc(id).update(updates);
    } catch (e) {
      print('Error updating internship: $e');
      rethrow;
    }
  }

  // Delete internship
  Future<void> deleteInternship(String id) async {
    try {
      await _firestore.collection('internships').doc(id).delete();
    } catch (e) {
      print('Error deleting internship: $e');
      rethrow;
    }
  }

  // ==================== APPLICATION OPERATIONS ====================

  // Create application
  Future<String> createApplication(ApplicationModel application) async {
    try {
      // Check if student already applied
      QuerySnapshot existing = await _firestore
          .collection('applications')
          .where('studentId', isEqualTo: application.studentId)
          .where('internshipId', isEqualTo: application.internshipId)
          .get();

      if (existing.docs.isNotEmpty) {
        throw Exception('Anda sudah mengajukan lamaran untuk posisi ini');
      }

      // Create application
      DocumentReference doc = await _firestore
          .collection('applications')
          .add(application.toMap());

      // Update internship applicants count
      await _firestore
          .collection('internships')
          .doc(application.internshipId)
          .update({'applicants': FieldValue.increment(1)});

      return doc.id;
    } catch (e) {
      print('Error creating application: $e');
      rethrow;
    }
  }

  // Get applications by student
  Stream<List<ApplicationModel>> getApplicationsByStudent(String studentId) {
    return _firestore
        .collection('applications')
        .where('studentId', isEqualTo: studentId)
        .snapshots()
        .map((snapshot) {
          final docs = snapshot.docs
              .map((doc) => ApplicationModel.fromMap(doc.data(), doc.id))
              .toList();
          docs.sort((a, b) => b.appliedAt.compareTo(a.appliedAt));
          return docs;
        });
  }

  // Get applications by company
  Stream<List<ApplicationModel>> getApplicationsByCompany(String companyId) {
    return _firestore
        .collection('applications')
        .where('companyId', isEqualTo: companyId)
        .snapshots()
        .map((snapshot) {
          final docs = snapshot.docs
              .map((doc) => ApplicationModel.fromMap(doc.data(), doc.id))
              .toList();
          docs.sort((a, b) => b.appliedAt.compareTo(a.appliedAt));
          return docs;
        });
  }

  // Get all applications (for admin)
  Stream<List<ApplicationModel>> getAllApplications() {
    return _firestore.collection('applications').snapshots().map((snapshot) {
      final docs = snapshot.docs
          .map((doc) => ApplicationModel.fromMap(doc.data(), doc.id))
          .toList();
      docs.sort((a, b) => b.appliedAt.compareTo(a.appliedAt));
      return docs;
    });
  }

  // Get applications by status
  Stream<List<ApplicationModel>> getApplicationsByStatus(String status) {
    return _firestore
        .collection('applications')
        .where('status', isEqualTo: status)
        .snapshots()
        .map((snapshot) {
          final docs = snapshot.docs
              .map((doc) => ApplicationModel.fromMap(doc.data(), doc.id))
              .toList();
          docs.sort((a, b) => b.appliedAt.compareTo(a.appliedAt));
          return docs;
        });
  }

  // Update application status
  Future<void> updateApplicationStatus({
    required String applicationId,
    required String status,
    String? adminNotes,
  }) async {
    try {
      Map<String, dynamic> updates = {
        'status': status,
        'reviewedAt': DateTime.now(),
      };
      if (adminNotes != null) {
        updates['adminNotes'] = adminNotes;
      }

      await _firestore
          .collection('applications')
          .doc(applicationId)
          .update(updates);
    } catch (e) {
      print('Error updating application status: $e');
      rethrow;
    }
  }

  // ==================== COMPANY OPERATIONS ====================

  // Create company
  Future<String> createCompany(CompanyModel company) async {
    try {
      DocumentReference doc = await _firestore
          .collection('companies')
          .add(company.toMap());
      return doc.id;
    } catch (e) {
      print('Error creating company: $e');
      rethrow;
    }
  }

  // Get all companies
  Stream<List<CompanyModel>> getAllCompanies() {
    return _firestore
        .collection('companies')
        .orderBy('name')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => CompanyModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  // Get company by ID
  Future<CompanyModel?> getCompanyById(String id) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection('companies')
          .doc(id)
          .get();
      if (doc.exists) {
        return CompanyModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      print('Error getting company: $e');
      return null;
    }
  }

  // Update company
  Future<void> updateCompany(String id, Map<String, dynamic> updates) async {
    try {
      await _firestore.collection('companies').doc(id).update(updates);
    } catch (e) {
      print('Error updating company: $e');
      rethrow;
    }
  }

  // Delete company
  Future<void> deleteCompany(String id) async {
    try {
      await _firestore.collection('companies').doc(id).delete();
    } catch (e) {
      print('Error deleting company: $e');
      rethrow;
    }
  }

  // ==================== STATISTICS ====================

  // Get dashboard statistics for students
  Future<DashboardStats> getDashboardStats(String userId) async {
    try {
      // Get total internships count
      final internshipsSnapshot = await _firestore
          .collection('internships')
          .where('isActive', isEqualTo: true)
          .get();

      // Get user applications
      final applicationsSnapshot = await _firestore
          .collection('applications')
          .where('studentId', isEqualTo: userId)
          .get();

      final applications = applicationsSnapshot.docs;

      int sent = 0, processing = 0, accepted = 0;
      for (var app in applications) {
        final status = app['status'];
        if (status == 'Menunggu Verifikasi') {
          sent++;
        } else if (status == 'Diproses') {
          processing++;
        } else if (status == 'Diterima') {
          accepted++;
        }
      }

      return DashboardStats(
        totalInternships: internshipsSnapshot.docs.length,
        applicationsSent: sent,
        applicationsProcessing: processing,
        applicationsAccepted: accepted,
      );
    } catch (e) {
      print('Error getting dashboard stats: $e');
      return DashboardStats(
        totalInternships: 0,
        applicationsSent: 0,
        applicationsProcessing: 0,
        applicationsAccepted: 0,
      );
    }
  }

  // Get admin dashboard statistics
  Future<Map<String, int>> getAdminDashboardStats() async {
    try {
      final studentsCount = await _firestore
          .collection('users')
          .where('role', isEqualTo: 'student')
          .get()
          .then((snapshot) => snapshot.docs.length);

      final companiesCount = await _firestore
          .collection('companies')
          .get()
          .then((snapshot) => snapshot.docs.length);

      final internshipsCount = await _firestore
          .collection('internships')
          .where('isActive', isEqualTo: true)
          .get()
          .then((snapshot) => snapshot.docs.length);

      final applicationsCount = await _firestore
          .collection('applications')
          .get()
          .then((snapshot) => snapshot.docs.length);

      final pendingCount = await _firestore
          .collection('applications')
          .where('status', isEqualTo: 'pending')
          .get()
          .then((snapshot) => snapshot.docs.length);

      final approvedCount = await _firestore
          .collection('applications')
          .where('status', isEqualTo: 'approved')
          .get()
          .then((snapshot) => snapshot.docs.length);

      return {
        'students': studentsCount,
        'companies': companiesCount,
        'internships': internshipsCount,
        'applications': applicationsCount,
        'pending': pendingCount,
        'approved': approvedCount,
      };
    } catch (e) {
      print('Error getting admin dashboard stats: $e');
      return {};
    }
  }
}
