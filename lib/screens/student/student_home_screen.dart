import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../services/database_service.dart';
import '../../models/internship_model.dart';
import '../../utils/constants.dart';
import 'internship_detail_screen.dart';
import 'my_applications_screen.dart';
import 'student_profile_screen.dart';
import 'widgets/profile_incomplete_alert.dart';
import 'widgets/profile_completion_bar.dart';
import 'widgets/education_banner_widget.dart';
import 'widgets/internship_filter_widget.dart';
import 'widgets/application_stats_section_widget.dart';

class StudentHomeScreen extends StatefulWidget {
  const StudentHomeScreen({Key? key}) : super(key: key);

  @override
  State<StudentHomeScreen> createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends State<StudentHomeScreen> {
  final DatabaseService _databaseService = DatabaseService();
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;

    final List<Widget> _screens = [
      _HomeTab(databaseService: _databaseService),
      MyApplicationsScreen(studentId: user?.id ?? ''),
      StudentProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_getTitle()),
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _handleLogout(context),
            tooltip: 'Keluar',
          ),
        ],
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: AppConstants.primaryColor,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'Lamaran Saya',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }

  String _getTitle() {
    switch (_selectedIndex) {
      case 0:
        return 'Lowongan Magang';
      case 1:
        return 'Lamaran Saya';
      case 2:
        return 'Profil';
      default:
        return AppConstants.appName;
    }
  }

  Future<void> _handleLogout(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi'),
        content: const Text(AppConstants.confirmLogout),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.errorColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      await Provider.of<AuthProvider>(context, listen: false).signOut();
    }
  }
}

class _HomeTab extends StatefulWidget {
  final DatabaseService databaseService;

  const _HomeTab({required this.databaseService});

  @override
  State<_HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<_HomeTab> {
  String _searchQuery = '';
  String? _selectedMajor;
  String? _selectedLocation;
  String? _selectedDuration;

  List<InternshipModel> _filterInternships(List<InternshipModel> internships) {
    return internships.where((internship) {
      // Search filter
      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        if (!internship.title.toLowerCase().contains(query) &&
            !internship.companyName.toLowerCase().contains(query)) {
          return false;
        }
      }

      // Major filter
      if (_selectedMajor != null && _selectedMajor!.isNotEmpty) {
        if (!internship.requirements.toLowerCase().contains(_selectedMajor!)) {
          return false;
        }
      }

      // Location filter
      if (_selectedLocation != null && _selectedLocation!.isNotEmpty) {
        if (!internship.location.toLowerCase().contains(_selectedLocation!)) {
          return false;
        }
      }

      // Duration filter (simplified - just check if in description)
      if (_selectedDuration != null && _selectedDuration!.isNotEmpty) {
        if (!internship.description.toLowerCase().contains(
          _selectedDuration!,
        )) {
          return false;
        }
      }

      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;

    return SingleChildScrollView(
      child: Column(
        children: [
          // Header Card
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
                Text(
                  'Selamat Datang!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: AppConstants.fontSizeXLarge,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                Text(
                  'Temukan lowongan magang yang sesuai dengan minat Anda',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: AppConstants.fontSizeMedium,
                  ),
                ),
              ],
            ),
          ),

          // Dashboard Stats - Always show
          if (user != null)
            ApplicationStatsSectionWidget(
              onStatsTap: (status) {
                // Navigate to applications tab with status filter
                final parentState = context
                    .findAncestorStateOfType<_StudentHomeScreenState>();
                parentState?.setState(() {
                  parentState._selectedIndex = 1;
                });
                // After navigation, we need to pass the filter to MyApplicationsScreen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MyApplicationsScreen(
                      studentId: user.id,
                      statusFilter: status,
                    ),
                  ),
                ).then((_) {
                  // Return to applications tab when back
                  parentState?.setState(() {
                    parentState._selectedIndex = 1;
                  });
                });
              },
              onAllStatsTap: () {
                // Navigate to applications tab without filter
                final parentState = context
                    .findAncestorStateOfType<_StudentHomeScreenState>();
                parentState?.setState(() {
                  parentState._selectedIndex = 1;
                });
              },
            ),

          // Education Banner
          const EducationBannerWidget(),

          // Profile Completion Alert
          if (user != null) ProfileIncompleteAlert(user: user),

          // Profile Completion Bar
          if (user != null)
            Padding(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              child: ProfileCompletionBar(user: user),
            ),

          // Section title for internships with Filter button
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingMedium,
              vertical: AppConstants.paddingSmall,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'LOWONGAN MAGANG',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppConstants.textSecondaryColor,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(AppConstants.radiusMedium),
                        ),
                      ),
                      builder: (_) => InternshipFilterWidget(
                        onFilterChanged: (search, major, location, duration) {
                          setState(() {
                            _searchQuery = search;
                            _selectedMajor = major;
                            _selectedLocation = location;
                            _selectedDuration = duration;
                          });
                        },
                      ),
                    );
                  },
                  icon: const Icon(Icons.filter_list, size: 18),
                  label: const Text('Filter'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              ],
            ),
          ),

          // Internship List with filtering
          StreamBuilder<List<InternshipModel>>(
            stream: widget.databaseService.getActiveInternships(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              final allInternships = snapshot.data ?? [];
              final filteredInternships = _filterInternships(allInternships);

              if (filteredInternships.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(AppConstants.paddingLarge),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.work_off,
                          size: 80,
                          color: AppConstants.textSecondaryColor,
                        ),
                        const SizedBox(height: AppConstants.paddingMedium),
                        Text(
                          _searchQuery.isNotEmpty ||
                                  _selectedMajor != null ||
                                  _selectedLocation != null ||
                                  _selectedDuration != null
                              ? 'Tidak ada lowongan yang sesuai filter'
                              : 'Belum ada lowongan magang',
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeLarge,
                            color: AppConstants.textSecondaryColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                itemCount: filteredInternships.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final internship = filteredInternships[index];
                  return _InternshipCard(internship: internship);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _InternshipCard extends StatelessWidget {
  final InternshipModel internship;

  const _InternshipCard({required this.internship});

  @override
  Widget build(BuildContext context) {
    final availableSlots = internship.quota - internship.applicants;
    final isAvailable = availableSlots > 0;

    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  InternshipDetailScreen(internship: internship),
            ),
          );
        },
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Company Name
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppConstants.paddingSmall),
                    decoration: BoxDecoration(
                      color: AppConstants.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(
                        AppConstants.radiusSmall,
                      ),
                    ),
                    child: Icon(
                      Icons.business,
                      color: AppConstants.primaryColor,
                      size: AppConstants.iconSizeMedium,
                    ),
                  ),
                  const SizedBox(width: AppConstants.paddingSmall),
                  Expanded(
                    child: Text(
                      internship.companyName,
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeMedium,
                        color: AppConstants.textSecondaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  if (isAvailable)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.paddingSmall,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppConstants.successColor,
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusSmall,
                        ),
                      ),
                      child: Text(
                        'Tersedia',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: AppConstants.fontSizeSmall,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  else
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.paddingSmall,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppConstants.errorColor,
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusSmall,
                        ),
                      ),
                      child: Text(
                        'Penuh',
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

              // Title
              Text(
                internship.title,
                style: TextStyle(
                  fontSize: AppConstants.fontSizeLarge,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.textPrimaryColor,
                ),
              ),
              const SizedBox(height: AppConstants.paddingSmall),

              // Location & Duration
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: AppConstants.iconSizeSmall,
                    color: AppConstants.textSecondaryColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    internship.location,
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeSmall,
                      color: AppConstants.textSecondaryColor,
                    ),
                  ),
                  const SizedBox(width: AppConstants.paddingMedium),
                  Icon(
                    Icons.access_time,
                    size: AppConstants.iconSizeSmall,
                    color: AppConstants.textSecondaryColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${internship.duration} bulan',
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeSmall,
                      color: AppConstants.textSecondaryColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.paddingSmall),

              // Quota
              Row(
                children: [
                  Icon(
                    Icons.people,
                    size: AppConstants.iconSizeSmall,
                    color: AppConstants.textSecondaryColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Kuota: $availableSlots dari ${internship.quota}',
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
