import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/application_model.dart';
import '../../services/database_service.dart';
import '../../utils/constants.dart';
import '../../utils/status_utils.dart';
import 'widgets/application_status_badge.dart';

class MyApplicationsScreen extends StatelessWidget {
  final String studentId;
  final String? statusFilter;

  const MyApplicationsScreen({
    Key? key,
    required this.studentId,
    this.statusFilter,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final DatabaseService databaseService = DatabaseService();

    return StreamBuilder<List<ApplicationModel>>(
      stream: databaseService.getApplicationsByStudent(studentId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        final applications = snapshot.data ?? [];

        // Filter by status if statusFilter is provided
        List<ApplicationModel> filteredApplications = applications;
        if (statusFilter != null && statusFilter!.isNotEmpty) {
          filteredApplications = applications
              .where(
                (app) =>
                    app.status.toLowerCase() == statusFilter!.toLowerCase(),
              )
              .toList();
        }

        if (filteredApplications.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.assignment_outlined,
                  size: 80,
                  color: AppConstants.textSecondaryColor,
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                Text(
                  'Belum ada lamaran',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeLarge,
                    color: AppConstants.textSecondaryColor,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                Text(
                  'Mulai ajukan lamaran magang Anda',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeMedium,
                    color: AppConstants.textSecondaryColor,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          itemCount: filteredApplications.length,
          itemBuilder: (context, index) {
            final application = filteredApplications[index];
            return _ApplicationCard(application: application);
          },
        );
      },
    );
  }
}

class _ApplicationCard extends StatelessWidget {
  final ApplicationModel application;

  const _ApplicationCard({required this.application});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      child: InkWell(
        onTap: () {
          _showApplicationDetail(context, application);
        },
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with Status Badge
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status Badge
                  ApplicationStatusBadge(status: application.status, size: 60),
                  const SizedBox(width: AppConstants.paddingMedium),
                  // Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          application.internshipTitle,
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeLarge,
                            fontWeight: FontWeight.bold,
                            color: AppConstants.textPrimaryColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'PT ${application.companyName}',
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeMedium,
                            color: AppConstants.textSecondaryColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Status: ${application.status}',
                          style: TextStyle(
                            color: StatusUtils.getStatusColor(
                              application.status,
                            ),
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.paddingMedium),

              // Date
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: AppConstants.iconSizeSmall,
                    color: AppConstants.textSecondaryColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Diajukan: ${DateFormat('dd MMM yyyy').format(application.appliedAt)}',
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeSmall,
                      color: AppConstants.textSecondaryColor,
                    ),
                  ),
                ],
              ),

              // Admin Notes (if rejected)
              if (application.status == AppConstants.statusRejected &&
                  application.adminNotes != null)
                Padding(
                  padding: const EdgeInsets.only(
                    top: AppConstants.paddingSmall,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(AppConstants.paddingSmall),
                    decoration: BoxDecoration(
                      color: AppConstants.errorColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(
                        AppConstants.radiusSmall,
                      ),
                      border: Border.all(
                        color: AppConstants.errorColor.withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: AppConstants.iconSizeSmall,
                          color: AppConstants.errorColor,
                        ),
                        const SizedBox(width: AppConstants.paddingSmall),
                        Expanded(
                          child: Text(
                            application.adminNotes!,
                            style: TextStyle(
                              fontSize: AppConstants.fontSizeSmall,
                              color: AppConstants.errorColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showApplicationDetail(
    BuildContext context,
    ApplicationModel application,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppConstants.radiusLarge),
        ),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppConstants.textSecondaryColor.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.paddingLarge),

              // Title
              Text(
                'Detail Lamaran',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeXXLarge,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.primaryColor,
                ),
              ),
              const SizedBox(height: AppConstants.paddingLarge),

              // Status
              _DetailRow(
                label: 'Status',
                value: AppConstants.getStatusText(application.status),
                valueColor: AppConstants.getStatusColor(application.status),
              ),

              // Position
              _DetailRow(label: 'Posisi', value: application.internshipTitle),

              // Company
              _DetailRow(label: 'Perusahaan', value: application.companyName),

              // Applied Date
              _DetailRow(
                label: 'Tanggal Melamar',
                value: DateFormat('dd MMMM yyyy').format(application.appliedAt),
              ),

              // Reviewed Date
              if (application.reviewedAt != null)
                _DetailRow(
                  label: 'Tanggal Direview',
                  value: DateFormat(
                    'dd MMMM yyyy',
                  ).format(application.reviewedAt!),
                ),

              // Cover Letter
              if (application.coverLetter != null) ...[
                const SizedBox(height: AppConstants.paddingMedium),
                Text(
                  'Surat Lamaran',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeLarge,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                Container(
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  decoration: BoxDecoration(
                    color: AppConstants.backgroundColor,
                    borderRadius: BorderRadius.circular(
                      AppConstants.radiusMedium,
                    ),
                  ),
                  child: Text(
                    application.coverLetter!,
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeMedium,
                      height: 1.5,
                    ),
                  ),
                ),
              ],

              // Admin Notes
              if (application.adminNotes != null) ...[
                const SizedBox(height: AppConstants.paddingMedium),
                Text(
                  'Catatan Admin',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeLarge,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                Container(
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  decoration: BoxDecoration(
                    color: AppConstants.errorColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(
                      AppConstants.radiusMedium,
                    ),
                    border: Border.all(
                      color: AppConstants.errorColor.withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    application.adminNotes!,
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeMedium,
                      color: AppConstants.errorColor,
                      height: 1.5,
                    ),
                  ),
                ),
              ],

              // Documents
              const SizedBox(height: AppConstants.paddingMedium),
              Text(
                'Dokumen',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeLarge,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              if (application.cvUrl != null)
                _DocumentItem(
                  icon: Icons.description,
                  label: 'CV',
                  url: application.cvUrl!,
                ),
              if (application.certificateUrl != null)
                _DocumentItem(
                  icon: Icons.card_membership,
                  label: 'Sertifikat',
                  url: application.certificateUrl!,
                ),
              if (application.transcriptUrl != null)
                _DocumentItem(
                  icon: Icons.school,
                  label: 'Transkrip',
                  url: application.transcriptUrl!,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _DetailRow({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppConstants.paddingSmall),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontSize: AppConstants.fontSizeMedium,
                color: AppConstants.textSecondaryColor,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: AppConstants.fontSizeMedium,
                fontWeight: FontWeight.w500,
                color: valueColor ?? AppConstants.textPrimaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DocumentItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String url;

  const _DocumentItem({
    required this.icon,
    required this.label,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingSmall),
      padding: const EdgeInsets.all(AppConstants.paddingSmall),
      decoration: BoxDecoration(
        color: AppConstants.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppConstants.primaryColor,
            size: AppConstants.iconSizeMedium,
          ),
          const SizedBox(width: AppConstants.paddingSmall),
          Text(
            label,
            style: TextStyle(
              fontSize: AppConstants.fontSizeMedium,
              color: AppConstants.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
