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
