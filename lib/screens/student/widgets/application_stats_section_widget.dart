import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/application_stats_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../utils/constants.dart';

class ApplicationStatsSectionWidget extends StatefulWidget {
  final Function(String status) onStatsTap;
  final Function onAllStatsTap;

  const ApplicationStatsSectionWidget({
    Key? key,
    required this.onStatsTap,
    required this.onAllStatsTap,
  }) : super(key: key);

  @override
  State<ApplicationStatsSectionWidget> createState() =>
      _ApplicationStatsSectionWidgetState();
}

class _ApplicationStatsSectionWidgetState
    extends State<ApplicationStatsSectionWidget> {
  @override
  void initState() {
    super.initState();
    _fetchStats();
  }

  void _fetchStats() {
    final authProvider = context.read<AuthProvider>();
    final statsProvider = context.read<ApplicationStatsProvider>();

    if (authProvider.currentUser != null) {
      statsProvider.fetchApplicationStats(authProvider.currentUser!.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.read<AuthProvider>();

    if (authProvider.currentUser == null) {
      return const SizedBox.shrink();
    }

    return Consumer<ApplicationStatsProvider>(
      builder: (context, statsProvider, _) {
        if (statsProvider.isLoading) {
          return Padding(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Column(
              children: [
                const Text(
                  'STATISTIK LAMARAN ANDA',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeMedium,
                    fontWeight: FontWeight.bold,
                    color: AppConstants.textPrimaryColor,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                const CircularProgressIndicator(
                  color: AppConstants.primaryColor,
                ),
              ],
            ),
          );
        }

        if (statsProvider.error != null) {
          return Padding(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Column(
              children: [
                const Text(
                  'STATISTIK LAMARAN ANDA',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeMedium,
                    fontWeight: FontWeight.bold,
                    color: AppConstants.textPrimaryColor,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                Container(
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(
                      AppConstants.radiusSmall,
                    ),
                    border: Border.all(color: Colors.red.withOpacity(0.3)),
                  ),
                  child: Text(
                    'Gagal memuat statistik: ${statsProvider.error}',
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: AppConstants.fontSizeSmall,
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        final stats = statsProvider.stats;

        return Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'STATISTIK LAMARAN ANDA',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeMedium,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.textPrimaryColor,
                ),
              ),
              const SizedBox(height: AppConstants.paddingMedium),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildStatCard(
                      title: 'Total Lamaran',
                      count: stats.totalApplications,
                      color: AppConstants.primaryColor,
                      icon: Icons.all_inbox,
                      onTap: () => widget.onAllStatsTap(),
                    ),
                    const SizedBox(width: AppConstants.paddingSmall),
                    _buildStatCard(
                      title: 'Menunggu Verifikasi',
                      count: stats.sentApplications,
                      color: const Color(0xFFFFC107),
                      icon: Icons.pending_actions,
                      onTap: () => widget.onStatsTap('menunggu verifikasi'),
                    ),
                    const SizedBox(width: AppConstants.paddingSmall),
                    _buildStatCard(
                      title: 'Diproses',
                      count: stats.processingApplications,
                      color: const Color(0xFF2196F3),
                      icon: Icons.hourglass_bottom,
                      onTap: () => widget.onStatsTap('diproses'),
                    ),
                    const SizedBox(width: AppConstants.paddingSmall),
                    _buildStatCard(
                      title: 'Diterima',
                      count: stats.acceptedApplications,
                      color: const Color(0xFF4CAF50),
                      icon: Icons.check_circle,
                      onTap: () => widget.onStatsTap('diterima'),
                    ),
                    const SizedBox(width: AppConstants.paddingSmall),
                    _buildStatCard(
                      title: 'Ditolak',
                      count: stats.rejectedApplications,
                      color: const Color(0xFFF44336),
                      icon: Icons.cancel,
                      onTap: () => widget.onStatsTap('ditolak'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatCard({
    required String title,
    required int count,
    required Color color,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 130,
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          border: Border.all(color: color.withOpacity(0.3), width: 2),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingSmall),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: AppConstants.paddingSmall),
            Text(
              count.toString(),
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppConstants.textPrimaryColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                fontSize: AppConstants.fontSizeSmall,
                color: AppConstants.textSecondaryColor,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
