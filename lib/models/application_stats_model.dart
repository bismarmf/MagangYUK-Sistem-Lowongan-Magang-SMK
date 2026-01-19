class ApplicationStats {
  final int totalApplications;
  final int sentApplications;
  final int processingApplications;
  final int acceptedApplications;
  final int rejectedApplications;
  final List<String> statuses;

  ApplicationStats({
    required this.totalApplications,
    required this.sentApplications,
    required this.processingApplications,
    required this.acceptedApplications,
    required this.rejectedApplications,
    this.statuses = const [],
  });

  // Convenience getters
  int get pendingApplications => processingApplications;

  factory ApplicationStats.empty() {
    return ApplicationStats(
      totalApplications: 0,
      sentApplications: 0,
      processingApplications: 0,
      acceptedApplications: 0,
      rejectedApplications: 0,
    );
  }

  Map<String, int> toMap() {
    return {
      'total': totalApplications,
      'sent': sentApplications,
      'processing': processingApplications,
      'accepted': acceptedApplications,
      'rejected': rejectedApplications,
    };
  }
}
