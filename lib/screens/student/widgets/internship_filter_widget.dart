import 'package:flutter/material.dart';
import '../../../utils/constants.dart';

class InternshipFilterWidget extends StatefulWidget {
  final Function(
    String searchQuery,
    String? major,
    String? location,
    String? duration,
  )
  onFilterChanged;

  const InternshipFilterWidget({Key? key, required this.onFilterChanged})
    : super(key: key);

  @override
  State<InternshipFilterWidget> createState() => _InternshipFilterWidgetState();
}

class _InternshipFilterWidgetState extends State<InternshipFilterWidget> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedMajor;
  String? _selectedLocation;
  String? _selectedDuration;

  final List<String> _majors = [
    'TKJ (Teknik Komputer Jaringan)',
    'RPL (Rekayasa Perangkat Lunak)',
    'MM (Multimedia)',
    'ANIMASI (Animasi)',
    'DKV (Desain Komunikasi Visual)',
  ];

  final List<String> _locations = [
    'Jakarta',
    'Bandung',
    'Surabaya',
    'Medan',
    'Yogyakarta',
    'Online',
  ];

  final List<String> _durations = [
    '1-2 Bulan',
    '3-4 Bulan',
    '5-6 Bulan',
    '7-12 Bulan',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applyFilter() {
    widget.onFilterChanged(
      _searchController.text,
      _selectedMajor,
      _selectedLocation,
      _selectedDuration,
    );
    Navigator.pop(context);
  }

  void _resetFilter() {
    setState(() {
      _searchController.clear();
      _selectedMajor = null;
      _selectedLocation = null;
      _selectedDuration = null;
    });
    widget.onFilterChanged('', null, null, null);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: AppConstants.paddingMedium,
          right: AppConstants.paddingMedium,
          top: AppConstants.paddingMedium,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Filter Lowongan',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.paddingMedium),

            // Search
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Cari Perusahaan / Bidang',
                hintText: 'e.g., PT Maju Jaya, Web Developer',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                ),
              ),
            ),
            const SizedBox(height: AppConstants.paddingMedium),

            // Major Filter
            const Text(
              'Jurusan',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedMajor,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              hint: const Text('Pilih Jurusan'),
              items: _majors
                  .map(
                    (major) =>
                        DropdownMenuItem(value: major, child: Text(major)),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() => _selectedMajor = value);
              },
            ),
            const SizedBox(height: AppConstants.paddingMedium),

            // Location Filter
            const Text(
              'Lokasi',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedLocation,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              hint: const Text('Pilih Lokasi'),
              items: _locations
                  .map(
                    (location) => DropdownMenuItem(
                      value: location,
                      child: Text(location),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() => _selectedLocation = value);
              },
            ),
            const SizedBox(height: AppConstants.paddingMedium),

            // Duration Filter
            const Text(
              'Durasi Magang',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedDuration,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              hint: const Text('Pilih Durasi'),
              items: _durations
                  .map(
                    (duration) => DropdownMenuItem(
                      value: duration,
                      child: Text(duration),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() => _selectedDuration = value);
              },
            ),
            const SizedBox(height: AppConstants.paddingLarge),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _resetFilter,
                    child: const Text('Reset'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _applyFilter,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppConstants.primaryColor,
                    ),
                    child: const Text(
                      'Terapkan',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.paddingMedium),
          ],
        ),
      ),
    );
  }
}
