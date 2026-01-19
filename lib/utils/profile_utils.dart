import '../models/user_model.dart';

class ProfileUtils {
  static int calculateCompletion(UserModel user) {
    int completed = 0;
    int total =
        6; // Total required fields: name, email, phone, school, major, grade

    if (user.name.isNotEmpty) completed++;
    if (user.email.isNotEmpty) completed++;
    if (user.phone != null && user.phone!.isNotEmpty) completed++;
    if (user.school != null && user.school!.isNotEmpty) completed++;
    if (user.major != null && user.major!.isNotEmpty) completed++;
    if (user.grade != null && user.grade!.isNotEmpty) completed++;

    return ((completed / total) * 100).toInt();
  }

  static bool isProfileComplete(UserModel user) {
    return calculateCompletion(user) >= 100;
  }

  static List<String> getMissingFields(UserModel user) {
    List<String> missing = [];

    if (user.name.isEmpty) missing.add('Nama Lengkap');
    if (user.email.isEmpty) missing.add('Email');
    if (user.phone == null || user.phone!.isEmpty) missing.add('Nomor Telepon');
    if (user.school == null || user.school!.isEmpty)
      missing.add('Nama Sekolah');
    if (user.major == null || user.major!.isEmpty) missing.add('Jurusan');
    if (user.grade == null || user.grade!.isEmpty) missing.add('Kelas');

    return missing;
  }
}
