# Panduan Setup - Sistem Magang SMK

## Prasyarat

1. Flutter SDK (versi 3.9.2 atau lebih baru)
2. Dart SDK
3. Android Studio / VS Code dengan Flutter extension
4. Akun Firebase (gratis)
5. Git

## Langkah 1: Setup Firebase Project

### 1.1 Buat Firebase Project

1. Buka [Firebase Console](https://console.firebase.google.com/)
2. Klik "Add project" atau "Tambah project"
3. Masukkan nama project: `sistem-magang-smk`
4. Ikuti wizard setup hingga selesai

### 1.2 Enable Authentication

1. Di Firebase Console, pilih project Anda
2. Klik "Authentication" di menu sebelah kiri
3. Klik tab "Sign-in method"
4. Enable "Email/Password"
5. Klik "Save"

### 1.3 Setup Firestore Database

1. Klik "Firestore Database" di menu sebelah kiri
2. Klik "Create database"
3. Pilih "Start in production mode"
4. Pilih lokasi server (pilih yang terdekat, misalnya asia-southeast1)
5. Klik "Enable"

### 1.4 Setup Storage

1. Klik "Storage" di menu sebelah kiri
2. Klik "Get started"
3. Gunakan default security rules
4. Pilih lokasi yang sama dengan Firestore
5. Klik "Done"

### 1.5 Setup Web App

1. Di Firebase Console, klik ikon gear (⚙️) > Project settings
2. Scroll ke bawah ke bagian "Your apps"
3. Klik ikon Web (</>)
4. Masukkan app nickname: `Sistem Magang Web`
5. Centang "Also set up Firebase Hosting"
6. Klik "Register app"
7. **SIMPAN** Firebase configuration yang ditampilkan

## Langkah 2: Setup Flutter Project

### 2.1 Clone/Download Project

```bash
cd "d:/Semester 5/Pemograman Mobile II/PROJEK AKHIR/magang"
```

### 2.2 Install Dependencies

```bash
flutter pub get
```

### 2.3 Konfigurasi Firebase

Edit file `lib/main.dart` dan ganti Firebase configuration dengan yang Anda dapatkan dari Firebase Console:

```dart
await Firebase.initializeApp(
  options: const FirebaseOptions(
    apiKey: "YOUR_API_KEY",              // Ganti dengan API Key Anda
    authDomain: "YOUR_AUTH_DOMAIN",      // Ganti dengan Auth Domain Anda
    projectId: "YOUR_PROJECT_ID",        // Ganti dengan Project ID Anda
    storageBucket: "YOUR_STORAGE_BUCKET", // Ganti dengan Storage Bucket Anda
    messagingSenderId: "YOUR_MESSAGING_SENDER_ID", // Ganti dengan Messaging Sender ID Anda
    appId: "YOUR_APP_ID",                // Ganti dengan App ID Anda
  ),
);
```

### 2.4 Setup Firestore Security Rules

1. Buka Firebase Console > Firestore Database
2. Klik tab "Rules"
3. Copy paste rules dari file `DATABASE_SCHEMA.md`
4. Klik "Publish"

### 2.5 Setup Storage Security Rules

1. Buka Firebase Console > Storage
2. Klik tab "Rules"
3. Copy paste rules dari file `DATABASE_SCHEMA.md`
4. Klik "Publish"

## Langkah 3: Setup Firestore Indexes

Beberapa query memerlukan composite indexes. Buat indexes berikut:

1. Buka Firebase Console > Firestore Database
2. Klik tab "Indexes"
3. Klik "Add index"

### Index 1: Applications by Student
- Collection ID: `applications`
- Fields:
  - `studentId` (Ascending)
  - `appliedAt` (Descending)
- Query scope: Collection

### Index 2: Applications by Company
- Collection ID: `applications`
- Fields:
  - `companyId` (Ascending)
  - `appliedAt` (Descending)
- Query scope: Collection

### Index 3: Applications by Status
- Collection ID: `applications`
- Fields:
  - `status` (Ascending)
  - `appliedAt` (Descending)
- Query scope: Collection

### Index 4: Internships by Company
- Collection ID: `internships`
- Fields:
  - `companyId` (Ascending)
  - `createdAt` (Descending)
- Query scope: Collection

### Index 5: Active Internships
- Collection ID: `internships`
- Fields:
  - `isActive` (Ascending)
  - `createdAt` (Descending)
- Query scope: Collection

## Langkah 4: Buat Admin User

### 4.1 Buat User di Authentication

1. Buka Firebase Console > Authentication
2. Klik tab "Users"
3. Klik "Add user"
4. Masukkan:
   - Email: `admin@magang.com`
   - Password: `admin123` (ganti dengan password yang aman)
5. Klik "Add user"
6. **CATAT UID** user yang baru dibuat

### 4.2 Tambah Data Admin di Firestore

1. Buka Firebase Console > Firestore Database
2. Klik "Start collection"
3. Collection ID: `users`
4. Document ID: [Paste UID dari langkah 4.1]
5. Tambahkan fields:
   ```
   email: admin@magang.com
   name: Administrator
   role: admin
   createdAt: [pilih timestamp, set ke waktu sekarang]
   ```
6. Klik "Save"

## Langkah 5: Jalankan Aplikasi

### 5.1 Enable Web Support

```bash
flutter config --enable-web
```

### 5.2 Jalankan di Chrome

```bash
flutter run -d chrome
```

### 5.3 Build untuk Production

```bash
flutter build web
```

File hasil build akan ada di folder `build/web/`

## Langkah 6: Deploy ke Firebase Hosting (Opsional)

### 6.1 Install Firebase CLI

```bash
npm install -g firebase-tools
```

### 6.2 Login ke Firebase

```bash
firebase login
```

### 6.3 Initialize Firebase Hosting

```bash
firebase init hosting
```

Pilih:
- Use existing project: pilih project Anda
- Public directory: `build/web`
- Configure as single-page app: Yes
- Set up automatic builds: No

### 6.4 Deploy

```bash
flutter build web
firebase deploy --only hosting
```

Aplikasi Anda akan tersedia di: `https://[project-id].web.app`

## Langkah 7: Testing

### 7.1 Login sebagai Admin

1. Buka aplikasi
2. Login dengan:
   - Email: `admin@magang.com`
   - Password: `admin123` (atau password yang Anda set)
3. Anda akan masuk ke Dashboard Admin

### 7.2 Daftar sebagai Siswa

1. Klik "Daftar Sekarang"
2. Isi form pendaftaran
3. Klik "Daftar"
4. Login dengan akun yang baru dibuat
5. Anda akan masuk ke Dashboard Siswa

## Troubleshooting

### Error: Firebase not initialized

**Solusi:** Pastikan Firebase configuration di `lib/main.dart` sudah benar

### Error: Missing index

**Solusi:** 
1. Lihat error message untuk link ke Firebase Console
2. Klik link tersebut untuk membuat index otomatis
3. Tunggu beberapa menit hingga index selesai dibuat

### Error: Permission denied

**Solusi:** 
1. Periksa Firestore Security Rules
2. Pastikan user sudah login
3. Pastikan role user sudah benar di Firestore

### Error: CORS

**Solusi:**
1. Buka Firebase Console > Storage
2. Klik tab "Rules"
3. Pastikan rules sudah benar
4. Atau jalankan dengan `flutter run -d chrome --web-browser-flag "--disable-web-security"`

## Struktur Project

```
magang/
├── lib/
│   ├── main.dart                 # Entry point aplikasi
│   ├── models/                   # Data models
│   │   ├── user_model.dart
│   │   ├── company_model.dart
│   │   ├── internship_model.dart
│   │   └── application_model.dart
│   ├── services/                 # Business logic
│   │   ├── auth_service.dart
│   │   ├── database_service.dart
│   │   └── storage_service.dart
│   ├── providers/                # State management
│   │   └── auth_provider.dart
│   ├── screens/                  # UI screens
│   │   ├── auth/
│   │   ├── student/
│   │   └── admin/
│   ├── widgets/                  # Reusable widgets
│   └── utils/                    # Utilities
│       ├── constants.dart
│       └── validators.dart
├── web/                          # Web specific files
├── pubspec.yaml                  # Dependencies
├── DATABASE_SCHEMA.md            # Database documentation
└── SETUP_GUIDE.md               # This file
```

## Fitur Aplikasi

### Untuk Siswa:
- ✅ Registrasi dan login
- ✅ Lihat lowongan magang
- ✅ Ajukan lamaran magang
- ✅ Upload CV, sertifikat, transkrip
- ✅ Lihat status lamaran
- ✅ Edit profil

### Untuk Admin:
- ✅ Dashboard statistik
- ✅ Kelola lamaran (approve/reject)
- ✅ Lihat semua siswa
- ✅ Kelola perusahaan (coming soon)
- ✅ Kelola lowongan (coming soon)

## Kontak & Support

Jika ada pertanyaan atau masalah, silakan hubungi:
- Email: support@magang.com
- GitHub Issues: [link repository]

## Lisensi

MIT License - Bebas digunakan untuk keperluan pendidikan dan komersial.
