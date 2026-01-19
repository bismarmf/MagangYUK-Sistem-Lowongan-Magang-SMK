import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../models/internship_model.dart';
import '../../providers/auth_provider.dart';
import '../../utils/constants.dart';
import 'application_form_screen.dart';

class InternshipDetailScreen extends StatelessWidget {
  final InternshipModel internship;

  const InternshipDetailScreen({Key? key, required this.internship})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;
    final availableSlots = internship.quota - internship.applicants;
    final isAvailable = availableSlots > 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Lowongan'),
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppConstants.primaryColor,
                    AppConstants.secondaryColor,
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(
                          AppConstants.paddingMedium,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(
                            AppConstants.radiusMedium,
                          ),
                        ),
                        child: Icon(
                          Icons.business,
                          size: AppConstants.iconSizeLarge,
                          color: AppConstants.primaryColor,
                        ),
                      ),
                      const SizedBox(width: AppConstants.paddingMedium),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              internship.companyName,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: AppConstants.fontSizeLarge,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              internship.title,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: AppConstants.fontSizeMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Info Cards
                  Row(
                    children: [
                      Expanded(
                        child: _InfoCard(
                          icon: Icons.location_on,
                          title: 'Lokasi',
                          value: internship.location,
                        ),
                      ),
                      const SizedBox(width: AppConstants.paddingMedium),
                      Expanded(
                        child: _InfoCard(
                          icon: Icons.access_time,
                          title: 'Durasi',
                          value: '${internship.duration} bulan',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.paddingMedium),
                  Row(
                    children: [
                      Expanded(
                        child: _InfoCard(
                          icon: Icons.people,
                          title: 'Kuota',
                          value: '$availableSlots dari ${internship.quota}',
                          color: isAvailable
                              ? AppConstants.successColor
                              : AppConstants.errorColor,
                        ),
                      ),
                      const SizedBox(width: AppConstants.paddingMedium),
                      Expanded(
                        child: _InfoCard(
                          icon: Icons.calendar_today,
                          title: 'Mulai',
                          value: DateFormat(
                            'dd MMM yyyy',
                          ).format(internship.startDate),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.paddingXLarge),

                  // Description
                  _SectionTitle(title: 'Deskripsi'),
                  const SizedBox(height: AppConstants.paddingSmall),
                  Text(
                    internship.description,
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeMedium,
                      color: AppConstants.textPrimaryColor,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: AppConstants.paddingLarge),

                  // Requirements
                  _SectionTitle(title: 'Persyaratan'),
                  const SizedBox(height: AppConstants.paddingSmall),
                  Text(
                    internship.requirements,
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeMedium,
                      color: AppConstants.textPrimaryColor,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: AppConstants.paddingLarge),

                  // Period
                  _SectionTitle(title: 'Periode Magang'),
                  const SizedBox(height: AppConstants.paddingSmall),
                  Row(
                    children: [
                      Icon(
                        Icons.date_range,
                        size: AppConstants.iconSizeSmall,
                        color: AppConstants.primaryColor,
                      ),
                      const SizedBox(width: AppConstants.paddingSmall),
                      Text(
                        '${DateFormat('dd MMM yyyy').format(internship.startDate)} - ${DateFormat('dd MMM yyyy').format(internship.endDate)}',
                        style: TextStyle(
                          fontSize: AppConstants.fontSizeMedium,
                          color: AppConstants.textPrimaryColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.paddingXLarge),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: ElevatedButton(
            onPressed: isAvailable
                ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ApplicationFormScreen(
                          internship: internship,
                          studentId: user?.id ?? '',
                          studentName: user?.name ?? '',
                          studentEmail: user?.email ?? '',
                        ),
                      ),
                    );
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                vertical: AppConstants.paddingMedium,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              ),
            ),
            child: Text(
              isAvailable ? 'Ajukan Lamaran' : 'Kuota Penuh',
              style: TextStyle(
                fontSize: AppConstants.fontSizeLarge,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color? color;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: (color ?? AppConstants.primaryColor).withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        border: Border.all(
          color: (color ?? AppConstants.primaryColor).withOpacity(0.3),
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color ?? AppConstants.primaryColor,
            size: AppConstants.iconSizeMedium,
          ),
          const SizedBox(height: AppConstants.paddingSmall),
          Text(
            title,
            style: TextStyle(
              fontSize: AppConstants.fontSizeSmall,
              color: AppConstants.textSecondaryColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: AppConstants.fontSizeMedium,
              fontWeight: FontWeight.bold,
              color: color ?? AppConstants.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: AppConstants.fontSizeXLarge,
        fontWeight: FontWeight.bold,
        color: AppConstants.textPrimaryColor,
      ),
    );
  }
}
