import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/application_stats_model.dart';

class ApplicationStatsService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get application statistics for a specific student
  /// Returns ApplicationStats with counts for each status
  Future<ApplicationStats> getStudentApplicationStats(String studentId) async {
    try {
      print('[ApplicationStatsService] Fetching stats for student: $studentId');

      final applicationsSnapshot = await _firestore
          .collection('applications')
          .where('studentId', isEqualTo: studentId)
          .get();

      print(
        '[ApplicationStatsService] Found ${applicationsSnapshot.docs.length} total applications',
      );

      int sent = 0;
      int processing = 0;
      int accepted = 0;
      int rejected = 0;

      for (var doc in applicationsSnapshot.docs) {
        final status = doc['status'] ?? 'pending';
        print('[ApplicationStatsService] Application status: $status');

        switch (status.toLowerCase()) {
          case 'menunggu verifikasi':
          case 'pending':
            sent++;
            break;
          case 'diproses':
          case 'processing':
            processing++;
            break;
          case 'diterima':
          case 'approved':
            accepted++;
            break;
          case 'ditolak':
          case 'rejected':
            rejected++;
            break;
          default:
            sent++;
        }
      }

      final total = sent + processing + accepted + rejected;

      print('''
[ApplicationStatsService] Statistics Summary:
  - Total: $total
  - Sent: $sent
  - Processing: $processing
  - Accepted: $accepted
  - Rejected: $rejected
      ''');

      return ApplicationStats(
        totalApplications: total,
        sentApplications: sent,
        processingApplications: processing,
        acceptedApplications: accepted,
        rejectedApplications: rejected,
      );
    } catch (e) {
      print('[ApplicationStatsService] Error fetching stats: $e');
      return ApplicationStats.empty();
    }
  }

  /// Real-time stream of application statistics
  Stream<ApplicationStats> getStudentApplicationStatsStream(String studentId) {
    return _firestore
        .collection('applications')
        .where('studentId', isEqualTo: studentId)
        .snapshots()
        .map((snapshot) {
          int sent = 0;
          int processing = 0;
          int accepted = 0;
          int rejected = 0;

          for (var doc in snapshot.docs) {
            final status = doc['status'] ?? 'pending';

            switch (status.toLowerCase()) {
              case 'menunggu verifikasi':
              case 'pending':
                sent++;
                break;
              case 'diproses':
              case 'processing':
                processing++;
                break;
              case 'diterima':
              case 'approved':
                accepted++;
                break;
              case 'ditolak':
              case 'rejected':
                rejected++;
                break;
              default:
                sent++;
            }
          }

          return ApplicationStats(
            totalApplications: sent + processing + accepted + rejected,
            sentApplications: sent,
            processingApplications: processing,
            acceptedApplications: accepted,
            rejectedApplications: rejected,
          );
        });
  }
}
