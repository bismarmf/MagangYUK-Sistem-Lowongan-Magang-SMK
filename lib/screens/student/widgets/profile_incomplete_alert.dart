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
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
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
              .map(
                (field) => Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text('• $field', style: const TextStyle(fontSize: 12)),
                ),
              )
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
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text('Lengkapi Sekarang'),
            ),
          ),
        ],
      ),
    );
  }
}
