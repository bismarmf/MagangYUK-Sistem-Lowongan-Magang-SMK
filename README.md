# Sistem Pengajuan Magang untuk Siswa SMK

Aplikasi web berbasis Flutter untuk memudahkan siswa SMK dalam mengajukan lamaran magang ke berbagai perusahaan. Sistem ini dilengkapi dengan panel admin untuk mengelola lamaran dan perusahaan.

![Flutter](https://img.shields.io/badge/Flutter-3.9.2-blue)
![Firebase](https://img.shields.io/badge/Firebase-Latest-orange)
![License](https://img.shields.io/badge/License-MIT-green)

## 📋 Daftar Isi

- [Fitur](#-fitur)
- [Teknologi](#-teknologi)
- [Screenshot](#-screenshot)
- [Instalasi](#-instalasi)
- [Penggunaan](#-penggunaan)
- [Struktur Database](#-struktur-database)
- [Kontribusi](#-kontribusi)
- [Lisensi](#-lisensi)

## ✨ Fitur

### Untuk Siswa
- 📝 Registrasi dan login dengan email
- 🔍 Browse lowongan magang yang tersedia
- 📄 Ajukan lamaran dengan upload CV, sertifikat, dan transkrip
- 📊 Tracking status lamaran (pending, approved, rejected)
- 👤 Manajemen profil siswa
- 📱 Responsive design untuk berbagai ukuran layar

### Untuk Admin
- 📈 Dashboard dengan statistik lengkap
- ✅ Review dan approve/reject lamaran
- 👥 Manajemen data siswa
- 🏢 Manajemen data perusahaan
- 💼 Manajemen lowongan magang
- 📝 Tambah catatan pada setiap lamaran

### Untuk Perusahaan (Coming Soon)
- 📋 Post lowongan magang
- 👀 Lihat lamaran yang masuk
- ✔️ Accept/reject kandidat
- 📊 Dashboard perusahaan

## 🛠 Teknologi

### Frontend
- **Flutter** - Framework UI cross-platform
- **Provider** - State management
- **Material Design 3** - Design system

### Backend & Database
- **Firebase Authentication** - Autentikasi user
- **Cloud Firestore** - NoSQL database
- **Firebase Storage** - Penyimpanan file
- **Firebase Hosting** - Web hosting

### Dependencies Utama
```yaml
dependencies:
  flutter:
    sdk: flutter
  firebase_core: ^3.6.0
  firebase_auth: ^5.3.1
  cloud_firestore: ^5.4.4
  firebase_storage: ^12.3.4
  provider: ^6.1.2
  intl: ^0.19.0
  file_picker: ^8.1.2
  pdf: ^3.11.1
```

## 📸 Screenshot

### Login & Register
![Login Screen](screenshots/login.png)
![Register Screen](screenshots/register.png)

### Student Dashboard
![Student Home](screenshots/student-home.png)
![Internship Detail](screenshots/internship-detail.png)
![Application Form](screenshots/application-form.png)

### Admin Dashboard
![Admin Dashboard](screenshots/admin-dashboard.png)
![Applications Management](screenshots/applications-management.png)

## 🚀 Instalasi

### Prasyarat
- Flutter SDK (3.9.2 atau lebih baru)
- Dart SDK
- Firebase Account
- Git

### Langkah Instalasi

1. **Clone repository**
```bash
git clone https://github.com/yourusername/sistem-magang-smk.git
cd sistem-magang-smk
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Setup Firebase**
   - Buat project baru di [Firebase Console](https://console.firebase.google.com/)
   - Enable Authentication (Email/Password)
   - Setup Firestore Database
   - Setup Storage
   - Dapatkan Firebase configuration

4. **Konfigurasi Firebase**
   
   Edit `lib/main.dart` dan ganti dengan konfigurasi Firebase Anda:
   ```dart
   await Firebase.initializeApp(
     options: const FirebaseOptions(
       apiKey: "YOUR_API_KEY",
       authDomain: "YOUR_AUTH_DOMAIN",
       projectId: "YOUR_PROJECT_ID",
       storageBucket: "YOUR_STORAGE_BUCKET",
       messagingSenderId: "YOUR_MESSAGING_SENDER_ID",
       appId: "YOUR_APP_ID",
     ),
   );
   ```

5. **Setup Security Rules**
   
   Copy security rules dari `DATABASE_SCHEMA.md` ke:
   - Firestore Database Rules
   - Storage Rules

6. **Buat Admin User**
   
   Lihat panduan lengkap di `SETUP_GUIDE.md`

7. **Jalankan aplikasi**
```bash
flutter run -d chrome
```

## 📖 Penggunaan

### Login sebagai Admin
```
Email: admin@magang.com
Password: admin123
```

### Registrasi Siswa Baru
1. Klik "Daftar Sekarang" di halaman login
2. Isi form registrasi dengan data lengkap
3. Klik "Daftar"
4. Login dengan akun yang baru dibuat

### Mengajukan Lamaran (Siswa)
1. Login sebagai siswa
2. Browse lowongan magang di halaman beranda
3. Klik lowongan yang diminati
4. Klik "Ajukan Lamaran"
5. Isi surat lamaran
6. Upload CV (wajib)
7. Upload sertifikat dan transkrip (opsional)
8. Klik "Kirim Lamaran"

### Review Lamaran (Admin)
1. Login sebagai admin
2. Buka tab "Lamaran"
3. Filter berdasarkan status (Semua/Menunggu/Disetujui/Ditolak)
4. Klik lamaran untuk melihat detail
5. Klik "Setujui" atau "Tolak"
6. Tambahkan catatan jika diperlukan

## 🗄 Struktur Database

### Collections

#### users
```javascript
{
  id: string,
  email: string,
  name: string,
  role: string, // student, admin, company
  phone: string,
  school: string,
  major: string,
  grade: string,
  address: string,
  photoUrl: string,
  createdAt: timestamp
}
```

#### companies
```javascript
{
  id: string,
  name: string,
  email: string,
  phone: string,
  address: string,
  description: string,
  website: string,
  logoUrl: string,
  createdAt: timestamp
}
```

#### internships
```javascript
{
  id: string,
  companyId: string,
  companyName: string,
  title: string,
  description: string,
  requirements: string,
  location: string,
  duration: number,
  quota: number,
  applicants: number,
  startDate: timestamp,
  endDate: timestamp,
  createdAt: timestamp,
  isActive: boolean
}
```

#### applications
```javascript
{
  id: string,
  studentId: string,
  studentName: string,
  studentEmail: string,
  internshipId: string,
  internshipTitle: string,
  companyId: string,
  companyName: string,
  status: string, // pending, approved, rejected, completed
  coverLetter: string,
  cvUrl: string,
  certificateUrl: string,
  transcriptUrl: string,
  adminNotes: string,
  appliedAt: timestamp,
  reviewedAt: timestamp
}
```

Lihat dokumentasi lengkap di [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md)

## 📁 Struktur Project

```
magang/
├── lib/
│   ├── main.dart                      # Entry point
│   ├── models/                        # Data models
│   │   ├── user_model.dart
│   │   ├── company_model.dart
│   │   ├── internship_model.dart
│   │   └── application_model.dart
│   ├── services/                      # Business logic
│   │   ├── auth_service.dart
│   │   ├── database_service.dart
│   │   └── storage_service.dart
│   ├── providers/                     # State management
│   │   └── auth_provider.dart
│   ├── screens/                       # UI screens
│   │   ├── auth/
│   │   │   ├── login_screen.dart
│   │   │   └── register_screen.dart
│   │   ├── student/
│   │   │   ├── student_home_screen.dart
│   │   │   ├── internship_detail_screen.dart
│   │   │   ├── application_form_screen.dart
│   │   │   ├── my_applications_screen.dart
│   │   │   └── student_profile_screen.dart
│   │   └── admin/
│   │       ├── admin_home_screen.dart
│   │       ├── applications_management_screen.dart
│   │       ├── internships_management_screen.dart
│   │       └── companies_management_screen.dart
│   └── utils/                         # Utilities
│       ├── constants.dart
│       └── validators.dart
├── web/                               # Web assets
├── android/                           # Android config
├── ios/                               # iOS config
├── test/                              # Unit tests
├── pubspec.yaml                       # Dependencies
├── DATABASE_SCHEMA.md                 # Database docs
├── SETUP_GUIDE.md                     # Setup guide
└── README.md                          # This file
```

## 🤝 Kontribusi

Kontribusi sangat diterima! Silakan ikuti langkah berikut:

1. Fork repository ini
2. Buat branch baru (`git checkout -b feature/AmazingFeature`)
3. Commit perubahan (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Buat Pull Request

### Guidelines
- Ikuti style guide Flutter/Dart
- Tambahkan komentar untuk kode yang kompleks
- Update dokumentasi jika diperlukan
- Test fitur sebelum submit PR

## 🐛 Bug Reports

Jika menemukan bug, silakan buat issue dengan informasi:
- Deskripsi bug
- Langkah untuk reproduce
- Expected behavior
- Screenshots (jika ada)
- Environment (OS, Flutter version, dll)

## 📝 Roadmap

- [x] Authentication system
- [x] Student registration & profile
- [x] Browse internships
- [x] Apply for internships
- [x] Admin dashboard
- [x] Application management
- [ ] Company dashboard
- [ ] Internship management (CRUD)
- [ ] Company management (CRUD)
- [ ] Email notifications
- [ ] PDF report generation
- [ ] Advanced search & filters
- [ ] Mobile app (Android/iOS)
- [ ] Multi-language support

## 📄 Lisensi

Distributed under the MIT License. See `LICENSE` for more information.

## 👥 Tim Pengembang

- **Developer** - [Your Name](https://github.com/yourusername)

## 📞 Kontak

- Email: support@magang.com
- Website: https://magang.com
- GitHub: https://github.com/yourusername/sistem-magang-smk

## 🙏 Acknowledgments

- [Flutter](https://flutter.dev/)
- [Firebase](https://firebase.google.com/)
- [Material Design](https://material.io/)
- [Provider Package](https://pub.dev/packages/provider)

---

⭐ Jangan lupa beri star jika project ini membantu Anda!

Made with ❤️ for SMK Students
#   M a g a n g Y U K - S i s t e m - L o w o n g a n - M a g a n g - S M K  
 