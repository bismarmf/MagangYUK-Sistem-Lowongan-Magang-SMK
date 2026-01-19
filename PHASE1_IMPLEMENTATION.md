# 🚀 PHASE 1 IMPLEMENTATION PLAN - Essential Features

**Target:** 1-2 minggu (Sprint based)  
**Focus:** Core features yang membuat app "functional & professional"

---

## 📋 PHASE 1 FEATURE BREAKDOWN

### 1️⃣ Dashboard Mini (Statistics)

**File yang perlu dibuat/dimodifikasi:**
```
lib/
├── screens/student/
│   ├── student_home_screen.dart (MODIFY)
│   └── widgets/
│       ├── stats_card_widget.dart (NEW)
│       ├── education_banner_widget.dart (NEW)
│       └── profile_alert_widget.dart (NEW)
├── services/
│   └── database_service.dart (MODIFY - add getDashboardStats())
└── models/
    └── dashboard_stats_model.dart (NEW)
```

**Implementation Steps:**

**Step 1.1: Create Dashboard Stats Model**
```dart
// lib/models/dashboard_stats_model.dart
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
```

**Step 1.2: Add getDashboardStats() to DatabaseService**
```dart
// lib/services/database_service.dart
Future<DashboardStats> getDashboardStats(String userId) async {
  try {
    // Get total internships count
    final internshipsSnapshot = await _firestore
        .collection('internships')
        .where('isActive', isEqualTo: true)
        .get();
    
    // Get user applications
    final applicationsSnapshot = await _firestore
        .collection('applications')
        .where('studentId', isEqualTo: userId)
        .get();
    
    final applications = applicationsSnapshot.docs;
    
    int sent = 0, processing = 0, accepted = 0;
    for (var app in applications) {
      final status = app['status'];
      if (status == 'Menunggu Verifikasi') sent++;
      else if (status == 'Diproses') processing++;
      else if (status == 'Diterima') accepted++;
    }
    
    return DashboardStats(
      totalInternships: internshipsSnapshot.docs.length,
      applicationsSent: sent,
      applicationsProcessing: processing,
      applicationsAccepted: accepted,
    );
  } catch (e) {
    print('Error getting dashboard stats: $e');
    return DashboardStats(
      totalInternships: 0,
      applicationsSent: 0,
      applicationsProcessing: 0,
      applicationsAccepted: 0,
    );
  }
}
```

**Step 1.3: Create Stats Card Widget**
```dart
// lib/screens/student/widgets/stats_card_widget.dart
import 'package:flutter/material.dart';
import '../../../utils/constants.dart';

class StatsCardWidget extends StatelessWidget {
  final int count;
  final String label;
  final IconData icon;
  final Color color;

  const StatsCardWidget({
    required this.count,
    required this.label,
    required this.icon,
    this.color = AppConstants.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        border: Border.all(color: color.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),
          Text(
            '$count',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: AppConstants.textSecondaryColor,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
```

**Step 1.4: Modify StudentHomeScreen**
```dart
// Tambah di bagian atas setelah header
Container(
  width: double.infinity,
  padding: const EdgeInsets.all(AppConstants.paddingLarge),
  color: Colors.white,
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'STATISTIK LAMARAN ANDA',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppConstants.textSecondaryColor,
        ),
      ),
      const SizedBox(height: AppConstants.paddingMedium),
      FutureBuilder<DashboardStats>(
        future: _databaseService.getDashboardStats(user?.id ?? ''),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator();
          }
          
          final stats = snapshot.data;
          return GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            children: [
              StatsCardWidget(
                count: stats?.totalInternships ?? 0,
                label: 'Total',
                icon: Icons.work,
                color: AppConstants.primaryColor,
              ),
              StatsCardWidget(
                count: stats?.applicationsSent ?? 0,
                label: 'Sent',
                icon: Icons.send,
                color: Colors.orange,
              ),
              StatsCardWidget(
                count: stats?.applicationsProcessing ?? 0,
                label: 'Wait',
                icon: Icons.schedule,
                color: Colors.blue,
              ),
              StatsCardWidget(
                count: stats?.applicationsAccepted ?? 0,
                label: 'Accept',
                icon: Icons.check_circle,
                color: Colors.green,
              ),
            ],
          );
        },
      ),
    ],
  ),
)
```

**Timeline:** 2-3 hari

---

### 2️⃣ Status Badges & Color Coding

**File yang perlu dibuat:**
```
lib/
├── screens/student/
│   └── widgets/
│       └── application_status_badge.dart (NEW)
└── utils/
    └── status_utils.dart (NEW)
```

**Implementation:**

**Step 2.1: Create Status Utils**
```dart
// lib/utils/status_utils.dart
import 'package:flutter/material.dart';

class StatusUtils {
  static const String WAITING_VERIFICATION = 'Menunggu Verifikasi';
  static const String PROCESSING = 'Diproses';
  static const String ACCEPTED = 'Diterima';
  static const String REJECTED = 'Ditolak';

  static Color getStatusColor(String status) {
    switch (status) {
      case WAITING_VERIFICATION:
        return const Color(0xFFFFC107); // Yellow
      case PROCESSING:
        return const Color(0xFF2196F3); // Blue
      case ACCEPTED:
        return const Color(0xFF4CAF50); // Green
      case REJECTED:
        return const Color(0xFFF44336); // Red
      default:
        return Colors.grey;
    }
  }

  static IconData getStatusIcon(String status) {
    switch (status) {
      case WAITING_VERIFICATION:
        return Icons.access_time;
      case PROCESSING:
        return Icons.hourglass_top;
      case ACCEPTED:
        return Icons.check_circle;
      case REJECTED:
        return Icons.cancel;
      default:
        return Icons.help;
    }
  }
}
```

**Step 2.2: Create Status Badge Widget**
```dart
// lib/screens/student/widgets/application_status_badge.dart
import 'package:flutter/material.dart';
import '../../../utils/status_utils.dart';

class ApplicationStatusBadge extends StatelessWidget {
  final String status;
  final double size;

  const ApplicationStatusBadge({
    required this.status,
    this.size = 80,
  });

  @override
  Widget build(BuildContext context) {
    final color = StatusUtils.getStatusColor(status);
    final icon = StatusUtils.getStatusIcon(status);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            border: Border.all(color: color, width: 2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: size * 0.5),
        ),
        const SizedBox(height: 8),
        Text(
          status,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
```

**Step 2.3: Update Application Card**
```dart
// Ubah di my_applications_screen.dart
Container(
  padding: const EdgeInsets.all(AppConstants.paddingMedium),
  decoration: BoxDecoration(
    border: Border.all(color: Colors.grey.shade300),
    borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
  ),
  child: Row(
    children: [
      // Status badge
      ApplicationStatusBadge(
        status: application.status,
        size: 60,
      ),
      const SizedBox(width: AppConstants.paddingMedium),
      // Info
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PT ${application.companyName}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              'Status: ${application.status}',
              style: TextStyle(
                color: StatusUtils.getStatusColor(application.status),
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Dikirim: ${DateFormat('d MMM yyyy').format(application.appliedAt)}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    ],
  ),
)
```

**Timeline:** 1-2 hari

---

### 3️⃣ Profile Completeness Check & Alert

**File yang perlu dibuat/dimodifikasi:**
```
lib/
├── models/
│   └── user_model.dart (MODIFY)
├── screens/student/
│   ├── widgets/
│   │   └── profile_incomplete_alert.dart (NEW)
│   └── student_home_screen.dart (MODIFY)
└── utils/
    └── profile_utils.dart (NEW)
```

**Implementation:**

**Step 3.1: Create Profile Utils**
```dart
// lib/utils/profile_utils.dart
import '../models/user_model.dart';

class ProfileUtils {
  static int calculateCompletion(UserModel user) {
    int completed = 0;
    int total = 10; // Total fields yang harus diisi

    if (user.name.isNotEmpty) completed++;
    if (user.email.isNotEmpty) completed++;
    if (user.phone != null && user.phone!.isNotEmpty) completed++;
    if (user.school != null && user.school!.isNotEmpty) completed++;
    if (user.major != null && user.major!.isNotEmpty) completed++;
    if (user.grade != null && user.grade!.isNotEmpty) completed++;
    // CV, SK, Foto, Sertifikat akan ada di documents field
    
    return ((completed / total) * 100).toInt();
  }

  static bool isProfileComplete(UserModel user) {
    return calculateCompletion(user) == 100;
  }

  static List<String> getMissingFields(UserModel user) {
    List<String> missing = [];
    
    if (user.name.isEmpty) missing.add('Nama Lengkap');
    if (user.phone == null || user.phone!.isEmpty) missing.add('Nomor Telepon');
    if (user.school == null || user.school!.isEmpty) missing.add('Nama Sekolah');
    if (user.major == null || user.major!.isEmpty) missing.add('Jurusan');
    if (user.grade == null || user.grade!.isEmpty) missing.add('Kelas');
    
    return missing;
  }
}
```

**Step 3.2: Create Alert Widget**
```dart
// lib/screens/student/widgets/profile_incomplete_alert.dart
import 'package:flutter/material.dart';
import '../../../utils/constants.dart';
import '../../../utils/profile_utils.dart';
import '../../../models/user_model.dart';
import '../student_profile_screen.dart';

class ProfileIncompleteAlert extends StatelessWidget {
  final UserModel user;

  const ProfileIncompleteAlert({required this.user});

  @override
  Widget build(BuildContext context) {
    final completion = ProfileUtils.calculateCompletion(user);
    
    if (completion == 100) {
      return const SizedBox.shrink(); // Hide if complete
    }

    return Container(
      margin: const EdgeInsets.all(AppConstants.paddingMedium),
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.1),
        border: Border.all(color: Colors.orange, width: 2),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.warning_amber, color: Colors.orange, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Profil Anda Belum Lengkap',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      'Anda tidak bisa apply lamaran sampai profil 100% lengkap',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Progress bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Kelengkapan: $completion%',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: completion / 100,
                  minHeight: 8,
                  backgroundColor: Colors.grey.shade300,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    completion == 100 ? Colors.green : Colors.orange,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Missing fields
          Text(
            'Masih perlu diisi:',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
          ...ProfileUtils.getMissingFields(user)
              .map((field) => Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '• $field',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ))
              .toList(),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const StudentProfileScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
              child: const Text('Lengkapi Sekarang'),
            ),
          ),
        ],
      ),
    );
  }
}
```

**Step 3.3: Add to Dashboard**
```dart
// Add ke student_home_screen.dart _HomeTab build method
if (user != null)
  ProfileIncompleteAlert(user: user)
else
  const SizedBox.shrink(),
```

**Timeline:** 1-2 hari

---

### 4️⃣ Upload CV & Dokumen

**File yang perlu dibuat:**
```
lib/
├── screens/student/
│   └── widgets/
│       └── document_upload_widget.dart (NEW)
├── services/
│   └── storage_service.dart (NEW)
└── models/
    └── document_model.dart (NEW)
```

**Implementation:**

**Step 4.1: Create Document Model**
```dart
// lib/models/document_model.dart
class DocumentItem {
  final String id;
  final String name;
  final String type; // 'cv', 'surat_pengantar', 'sertifikat'
  final String url;
  final DateTime uploadedAt;
  final int sizeInMB;

  DocumentItem({
    required this.id,
    required this.name,
    required this.type,
    required this.url,
    required this.uploadedAt,
    required this.sizeInMB,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'url': url,
      'uploadedAt': uploadedAt,
      'sizeInMB': sizeInMB,
    };
  }
}
```

**Step 4.2: Create Storage Service**
```dart
// lib/services/storage_service.dart
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';
import '../models/document_model.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<DocumentItem?> uploadDocument({
    required String userId,
    required String type, // 'cv', 'surat_pengantar', etc
  }) async {
    try {
      // Pick file
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg'],
        withData: true,
      );

      if (result == null) return null;

      final file = result.files.first;
      
      // Validate file size (max 5MB)
      if (file.size! > 5 * 1024 * 1024) {
        throw Exception('File size exceeds 5MB limit');
      }

      // Upload to Firebase Storage
      final path = 'users/$userId/documents/$type/${file.name}';
      final ref = _storage.ref(path);
      
      await ref.putData(file.bytes!);
      final url = await ref.getDownloadURL();

      return DocumentItem(
        id: ref.name,
        name: file.name,
        type: type,
        url: url,
        uploadedAt: DateTime.now(),
        sizeInMB: (file.size! / (1024 * 1024)).toInt(),
      );
    } catch (e) {
      print('Error uploading document: $e');
      rethrow;
    }
  }

  Future<void> deleteDocument({
    required String userId,
    required String type,
    required String fileName,
  }) async {
    try {
      final ref = _storage.ref('users/$userId/documents/$type/$fileName');
      await ref.delete();
    } catch (e) {
      print('Error deleting document: $e');
      rethrow;
    }
  }
}
```

**Step 4.3: Create Upload Widget**
```dart
// lib/screens/student/widgets/document_upload_widget.dart
import 'package:flutter/material.dart';
import '../../../utils/constants.dart';
import '../../../services/storage_service.dart';
import '../../../models/document_model.dart';
import '../../../models/user_model.dart';
import '../../../providers/auth_provider.dart';

class DocumentUploadWidget extends StatefulWidget {
  final String docType; // 'cv', 'surat_pengantar', etc
  final String label;
  final String description;
  final DocumentItem? existingDoc;
  final Function(DocumentItem) onSuccess;

  const DocumentUploadWidget({
    required this.docType,
    required this.label,
    required this.description,
    this.existingDoc,
    required this.onSuccess,
  });

  @override
  State<DocumentUploadWidget> createState() => _DocumentUploadWidgetState();
}

class _DocumentUploadWidgetState extends State<DocumentUploadWidget> {
  final StorageService _storage = StorageService();
  bool _isUploading = false;

  Future<void> _handleUpload() async {
    try {
      setState(() => _isUploading = true);

      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final userId = authProvider.currentUser?.id;

      if (userId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('User not found')),
        );
        return;
      }

      final doc = await _storage.uploadDocument(
        userId: userId,
        type: widget.docType,
      );

      if (doc != null) {
        widget.onSuccess(doc);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Document uploaded successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Upload failed: $e')),
      );
    } finally {
      setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.description,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 12),
          if (widget.existingDoc != null)
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.existingDoc!.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          '${widget.existingDoc!.sizeInMB} MB',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: _isUploading ? null : _handleUpload,
                    child: const Text('Ganti', style: TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            )
          else
            ElevatedButton.icon(
              onPressed: _isUploading ? null : _handleUpload,
              icon: _isUploading
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.upload_file),
              label: Text(_isUploading ? 'Uploading...' : 'Upload File'),
            ),
        ],
      ),
    );
  }
}
```

**Timeline:** 2-3 hari

---

### 5️⃣ Profile Completeness Progress Bar

**File yang perlu dibuat:**
```
lib/
└── screens/student/
    └── widgets/
        └── profile_completion_bar.dart (NEW)
```

**Implementation:**

```dart
// lib/screens/student/widgets/profile_completion_bar.dart
import 'package:flutter/material.dart';
import '../../../utils/constants.dart';
import '../../../utils/profile_utils.dart';
import '../../../models/user_model.dart';

class ProfileCompletionBar extends StatelessWidget {
  final UserModel user;

  const ProfileCompletionBar({required this.user});

  @override
  Widget build(BuildContext context) {
    final completion = ProfileUtils.calculateCompletion(user);

    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.05),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'KELENGKAPAN PROFIL',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: AppConstants.textSecondaryColor,
                ),
              ),
              Text(
                '$completion%',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: completion == 100 ? Colors.green : Colors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: completion / 100,
              minHeight: 10,
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation<Color>(
                completion == 100 ? Colors.green : Colors.blue,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              ...ProfileUtils.getMissingFields(user)
                  .map((field) => Chip(
                        label: Text(field, style: const TextStyle(fontSize: 11)),
                        avatar: const Icon(Icons.close, size: 16),
                        backgroundColor: Colors.red.withOpacity(0.1),
                      ))
                  .toList(),
            ],
          ),
        ],
      ),
    );
  }
}
```

**Timeline:** 1 hari

---

## 📊 PHASE 1 TIMELINE

```
Week 1:
├─ Day 1-2: Dashboard Mini + Stats Card (UC-1, UC-2)
├─ Day 2-3: Status Badges + Color Coding (UC-2)
├─ Day 3-4: Profile Completeness + Alert (UC-3, UC-4)
└─ Day 5: Testing + Debugging

Week 2:
├─ Day 1-2: Upload Documents + Storage Service (UC-5)
├─ Day 2-3: Profile Completion Bar (UC-6)
├─ Day 3-4: Integration Testing
└─ Day 5: Polish UI/UX + Final Testing
```

---

## ✅ TESTING CHECKLIST

### Unit Testing
- [ ] `getDashboardStats()` return correct values
- [ ] `calculateCompletion()` return 0-100
- [ ] `getStatusColor()` return correct color per status

### Integration Testing
- [ ] Dashboard stats update setelah apply
- [ ] Status badge warna sesuai status
- [ ] Profile alert muncul saat incomplete
- [ ] Upload document success & stored

### UI Testing
- [ ] Dashboard responsive (mobile/tablet)
- [ ] Alert dismiss setelah edit profil
- [ ] Progress bar smooth animation
- [ ] Status badges display correctly

---

## 📦 DEPENDENCIES YANG DIPERLUKAN

Tambah ke `pubspec.yaml`:

```yaml
dependencies:
  file_picker: ^5.3.0  # Untuk upload file
  intl: ^0.19.0         # Untuk date formatting
```

Run:
```bash
flutter pub get
```

---

## 🎯 SUCCESS CRITERIA

✅ **Phase 1 Selesai Jika:**

1. Dashboard menampilkan stats 4 card dengan data akurat
2. Status badges warna-warni sesuai status (🟡🔵🟢🔴)
3. Profile alert muncul jika incomplete & hilang saat complete
4. Bisa upload CV & SK dengan validasi size/type
5. Progress bar menampilkan % kelengkapan real-time
6. Semua fitur berfungsi di mobile & tablet
7. No error di console logs

---

## 🚀 NEXT AFTER PHASE 1

Setelah Phase 1 selesai, lanjut ke:
- **Phase 2:** Banner Edukasi + Filter Lowongan + Timeline Detail
- **Phase 3:** Notifikasi + Multi-role system + Bookmark

Good luck! 🎉
