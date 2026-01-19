import 'package:flutter/foundation.dart';
import '../models/application_stats_model.dart';
import '../services/application_stats_service.dart';

class ApplicationStatsProvider extends ChangeNotifier {
  final ApplicationStatsService _statsService = ApplicationStatsService();

  ApplicationStats _stats = ApplicationStats.empty();
  bool _isLoading = false;
  String? _error;

  // Getters
  ApplicationStats get stats => _stats;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Fetch application statistics for a student
  Future<void> fetchApplicationStats(String studentId) async {
    if (studentId.isEmpty) {
      print('[ApplicationStatsProvider] Empty student ID provided');
      _stats = ApplicationStats.empty();
      notifyListeners();
      return;
    }

    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      print(
        '[ApplicationStatsProvider] Fetching stats for student: $studentId',
      );
      _stats = await _statsService.getStudentApplicationStats(studentId);

      print('[ApplicationStatsProvider] Stats fetched successfully');
    } catch (e) {
      print('[ApplicationStatsProvider] Error: $e');
      _error = e.toString();
      _stats = ApplicationStats.empty();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Listen to real-time statistics changes
  Stream<ApplicationStats> getStatsStream(String studentId) {
    return _statsService.getStudentApplicationStatsStream(studentId);
  }

  /// Reset stats
  void reset() {
    _stats = ApplicationStats.empty();
    _isLoading = false;
    _error = null;
    notifyListeners();
  }
}
