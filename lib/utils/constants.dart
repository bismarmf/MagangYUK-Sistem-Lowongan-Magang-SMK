import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'Sistem Magang SMK';
  static const String appVersion = '1.0.0';

  // Colors
  static const Color primaryColor = Color(0xFF2196F3);
  static const Color secondaryColor = Color(0xFF03A9F4);
  static const Color accentColor = Color(0xFFFF9800);
  static const Color errorColor = Color(0xFFF44336);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color warningColor = Color(0xFFFFC107);
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color cardColor = Colors.white;
  static const Color textPrimaryColor = Color(0xFF212121);
  static const Color textSecondaryColor = Color(0xFF757575);

  // Status Colors
  static const Color pendingColor = Color(0xFFFFC107);
  static const Color approvedColor = Color(0xFF4CAF50);
  static const Color rejectedColor = Color(0xFFF44336);
  static const Color completedColor = Color(0xFF2196F3);

  // Roles
  static const String roleStudent = 'student';
  static const String roleAdmin = 'admin';
  static const String roleCompany = 'company';

  // Application Status
  static const String statusPending = 'pending';
  static const String statusApproved = 'approved';
  static const String statusRejected = 'rejected';
  static const String statusCompleted = 'completed';

  // Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Border Radius
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
  static const double radiusXLarge = 16.0;

  // Font Sizes
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 20.0;
  static const double fontSizeXXLarge = 24.0;

  // Icon Sizes
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  static const double iconSizeXLarge = 48.0;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxFileSize = 5 * 1024 * 1024; // 5MB

  // Date Formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
  static const String timeFormat = 'HH:mm';

  // Error Messages
  static const String errorGeneric = 'Terjadi kesalahan. Silakan coba lagi.';
  static const String errorNetwork = 'Tidak ada koneksi internet.';
  static const String errorAuth = 'Email atau password salah.';
  static const String errorEmailInUse = 'Email sudah terdaftar.';
  static const String errorWeakPassword = 'Password terlalu lemah.';
  static const String errorInvalidEmail = 'Format email tidak valid.';

  // Success Messages
  static const String successSignUp = 'Pendaftaran berhasil!';
  static const String successSignIn = 'Login berhasil!';
  static const String successApply = 'Lamaran berhasil dikirim!';
  static const String successUpdate = 'Data berhasil diperbarui!';
  static const String successDelete = 'Data berhasil dihapus!';

  // Confirmation Messages
  static const String confirmDelete = 'Apakah Anda yakin ingin menghapus?';
  static const String confirmLogout = 'Apakah Anda yakin ingin keluar?';
  static const String confirmApprove =
      'Apakah Anda yakin ingin menyetujui lamaran ini?';
  static const String confirmReject =
      'Apakah Anda yakin ingin menolak lamaran ini?';

  // Helper Methods
  static Color getStatusColor(String status) {
    switch (status) {
      case statusPending:
        return pendingColor;
      case statusApproved:
        return approvedColor;
      case statusRejected:
        return rejectedColor;
      case statusCompleted:
        return completedColor;
      default:
        return textSecondaryColor;
    }
  }

  static String getStatusText(String status) {
    switch (status) {
      case statusPending:
        return 'Menunggu';
      case statusApproved:
        return 'Disetujui';
      case statusRejected:
        return 'Ditolak';
      case statusCompleted:
        return 'Selesai';
      default:
        return status;
    }
  }

  static String getRoleText(String role) {
    switch (role) {
      case roleStudent:
        return 'Siswa';
      case roleAdmin:
        return 'Admin';
      case roleCompany:
        return 'Perusahaan';
      default:
        return role;
    }
  }
}
