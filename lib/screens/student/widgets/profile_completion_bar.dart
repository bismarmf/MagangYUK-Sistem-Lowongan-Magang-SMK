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
                  .map(
                    (field) => Chip(
                      label: Text(field, style: const TextStyle(fontSize: 11)),
                      avatar: const Icon(Icons.close, size: 16),
                      backgroundColor: Colors.red.withOpacity(0.1),
                    ),
                  )
                  .toList(),
            ],
          ),
        ],
      ),
    );
  }
}
