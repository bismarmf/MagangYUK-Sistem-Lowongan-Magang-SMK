import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class CompaniesManagementScreen extends StatelessWidget {
  const CompaniesManagementScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.business, size: 80, color: AppConstants.primaryColor),
          const SizedBox(height: AppConstants.paddingMedium),
          Text(
            'Kelola Perusahaan',
            style: TextStyle(
              fontSize: AppConstants.fontSizeXLarge,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppConstants.paddingSmall),
          Text(
            'Fitur ini akan segera tersedia',
            style: TextStyle(
              fontSize: AppConstants.fontSizeMedium,
              color: AppConstants.textSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
