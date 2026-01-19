class DashboardStats {
  final int totalInternships;
  final int applicationsSent;
  final int applicationsProcessing;
  final int applicationsAccepted;

  DashboardStats({
    required this.totalInternships,
    required this.applicationsSent,
    required this.applicationsProcessing,
    required this.applicationsAccepted,
  });

  int get totalApplications =>
      applicationsSent + applicationsProcessing + applicationsAccepted;

  int get profileCompleteness => 70; // Will calculate from user data
}
