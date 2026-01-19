import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/application_model.dart';
import '../../services/database_service.dart';
import '../../utils/constants.dart';

class ApplicationsManagementScreen extends StatefulWidget {
  const ApplicationsManagementScreen({Key? key}) : super(key: key);

  @override
  State<ApplicationsManagementScreen> createState() =>
      _ApplicationsManagementScreenState();
}

class _ApplicationsManagementScreenState
    extends State<ApplicationsManagementScreen> {
  final DatabaseService _databaseService = DatabaseService();
  String _selectedFilter = 'all';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Filter Tabs
        Container(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _FilterChip(
                  label: 'Semua',
                  isSelected: _selectedFilter == 'all',
                  onTap: () => setState(() => _selectedFilter = 'all'),
                ),
                _FilterChip(
                  label: 'Menunggu',
                  isSelected: _selectedFilter == AppConstants.statusPending,
                  onTap: () => setState(
                    () => _selectedFilter = AppConstants.statusPending,
                  ),
                  color: AppConstants.pendingColor,
                ),
                _FilterChip(
                  label: 'Disetujui',
                  isSelected: _selectedFilter == AppConstants.statusApproved,
                  onTap: () => setState(
                    () => _selectedFilter = AppConstants.statusApproved,
                  ),
                  color: AppConstants.approvedColor,
                ),
                _FilterChip(
                  label: 'Ditolak',
                  isSelected: _selectedFilter == AppConstants.statusRejected,
                  onTap: () => setState(
                    () => _selectedFilter = AppConstants.statusRejected,
                  ),
                  color: AppConstants.rejectedColor,
                ),
              ],
            ),
          ),
        ),

        // Applications List
        Expanded(
          child: StreamBuilder<List<ApplicationModel>>(
            stream: _selectedFilter == 'all'
                ? _databaseService.getAllApplications()
                : _databaseService.getApplicationsByStatus(_selectedFilter),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              final applications = snapshot.data ?? [];

              if (applications.isEmpty) {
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
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                itemCount: applications.length,
                itemBuilder: (context, index) {
                  return _ApplicationCard(
                    application: applications[index],
                    onReview: () => _showReviewDialog(applications[index]),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _showReviewDialog(ApplicationModel application) async {
    final TextEditingController notesController = TextEditingController(
      text: application.adminNotes,
    );

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Review Lamaran'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                application.studentName,
                style: TextStyle(
                  fontSize: AppConstants.fontSizeLarge,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                application.internshipTitle,
                style: TextStyle(
                  fontSize: AppConstants.fontSizeMedium,
                  color: AppConstants.textSecondaryColor,
                ),
              ),
              const SizedBox(height: AppConstants.paddingMedium),
              TextField(
                controller: notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Catatan (opsional)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          if (application.status == AppConstants.statusPending) ...[
            ElevatedButton(
              onPressed: () async {
                await _updateApplicationStatus(
                  application.id,
                  AppConstants.statusRejected,
                  notesController.text.trim(),
                );
                if (mounted) Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.errorColor,
                foregroundColor: Colors.white,
              ),
              child: const Text('Tolak'),
            ),
            ElevatedButton(
              onPressed: () async {
                await _updateApplicationStatus(
                  application.id,
                  AppConstants.statusApproved,
                  notesController.text.trim(),
                );
                if (mounted) Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.successColor,
                foregroundColor: Colors.white,
              ),
              child: const Text('Setujui'),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _updateApplicationStatus(
    String applicationId,
    String status,
    String? notes,
  ) async {
    try {
      await _databaseService.updateApplicationStatus(
        applicationId: applicationId,
        status: status,
        adminNotes: notes,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Status lamaran berhasil diperbarui'),
            backgroundColor: AppConstants.successColor,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppConstants.errorColor,
          ),
        );
      }
    }
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Color? color;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppConstants.paddingSmall),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => onTap(),
        backgroundColor: Colors.white,
        selectedColor: (color ?? AppConstants.primaryColor).withOpacity(0.2),
        labelStyle: TextStyle(
          color: isSelected
              ? (color ?? AppConstants.primaryColor)
              : AppConstants.textSecondaryColor,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}

class _ApplicationCard extends StatelessWidget {
  final ApplicationModel application;
  final VoidCallback onReview;

  const _ApplicationCard({required this.application, required this.onReview});

  @override
  Widget build(BuildContext context) {
    final statusColor = AppConstants.getStatusColor(application.status);
    final statusText = AppConstants.getStatusText(application.status);

    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      child: InkWell(
        onTap: onReview,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          application.studentName,
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeLarge,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          application.studentEmail,
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeSmall,
                            color: AppConstants.textSecondaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.paddingSmall,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor,
                      borderRadius: BorderRadius.circular(
                        AppConstants.radiusSmall,
                      ),
                    ),
                    child: Text(
                      statusText,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: AppConstants.fontSizeSmall,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              Text(
                application.internshipTitle,
                style: TextStyle(
                  fontSize: AppConstants.fontSizeMedium,
                  color: AppConstants.primaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                application.companyName,
                style: TextStyle(
                  fontSize: AppConstants.fontSizeSmall,
                  color: AppConstants.textSecondaryColor,
                ),
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: AppConstants.iconSizeSmall,
                    color: AppConstants.textSecondaryColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    DateFormat('dd MMM yyyy').format(application.appliedAt),
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeSmall,
                      color: AppConstants.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
