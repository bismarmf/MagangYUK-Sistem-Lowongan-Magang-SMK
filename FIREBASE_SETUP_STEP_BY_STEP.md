# 🔥 Panduan Setup Firebase - Step by Step dengan Screenshot

Panduan lengkap untuk setup Firebase dari awal sampai selesai.

---

## 📋 Persiapan

**Yang Anda Butuhkan:**
- ✅ Akun Google (Gmail)
- ✅ Browser (Chrome/Firefox/Edge)
- ✅ Koneksi internet

**Estimasi Waktu:** 15-20 menit

---

## STEP 1: Buat Firebase Project (5 menit)

### 1.1 Buka Firebase Console

1. Buka browser Anda
2. Ketik di address bar: `https://console.firebase.google.com/`
3. Tekan Enter
4. Login dengan akun Google Anda

**Screenshot yang akan Anda lihat:**
```
┌─────────────────────────────────────────┐
│  Firebase Console                       │
│  ┌───────────────────────────────────┐ │
│  │  Welcome to Firebase              │ │
│  │                                   │ │
│  │  [+ Add project]                  │ │
│  │                                   │ │
│  └───────────────────────────────────┘ │
└─────────────────────────────────────────┘
```

### 1.2 Klik "Add project" atau "Tambahkan project"

1. Klik tombol besar **"+ Add project"** atau **"+ Tambahkan project"**
2. Anda akan masuk ke wizard pembuatan project

### 1.3 Masukkan Nama Project

**Halaman 1 dari 3:**

1. Di field "Project name", ketik: `sistem-magang-smk`
2. Anda akan melihat Project ID otomatis dibuat: `sistem-magang-smk-xxxxx`
3. Centang checkbox "I accept the Firebase terms"
4. Klik tombol **"Continue"**

```
┌─────────────────────────────────────────┐
│  Create a project                       │
│  Step 1 of 3                           │
│                                         │
│  Project name                           │
│  ┌─────────────────────────────────┐  │
│  │ sistem-magang-smk               │  │
│  └─────────────────────────────────┘  │
│                                         │
│  Your Firebase project ID:              │
│  sistem-magang-smk-xxxxx               │
│                                         │
│  ☑ I accept the Firebase terms         │
│                                         │
│  [Continue]                             │
└─────────────────────────────────────────┘
```

### 1.4 Google Analytics (Opsional)

**Halaman 2 dari 3:**

1. Anda akan ditanya: "Enable Google Analytics for this project?"
2. **Pilihan 1 (Recommended):** Toggle OFF (matikan) - lebih cepat
3. **Pilihan 2:** Biarkan ON jika ingin analytics
4. Klik **"Continue"** atau **"Create project"**

```
┌─────────────────────────────────────────┐
│  Create a project                       │
│  Step 2 of 3                           │
│                                         │
│  Enable Google Analytics                │
│  ┌─────────────────────────────────┐  │
│  │ [Toggle ON/OFF]                 │  │
│  └─────────────────────────────────┘  │
│                                         │
│  [Continue]                             │
└─────────────────────────────────────────┘
```

### 1.5 Tunggu Project Dibuat

1. Firebase akan membuat project Anda
2. Tunggu 10-30 detik
3. Anda akan melihat loading animation
4. Setelah selesai, klik **"Continue"**

```
┌─────────────────────────────────────────┐
│  Creating your project...               │
│                                         │
│  ⏳ Setting up your project            │
│  ⏳ Preparing Firebase services         │
│  ⏳ Your project is ready!              │
│                                         │
│  [Continue]                             │
└─────────────────────────────────────────┘
```

---

## STEP 2: Enable Authentication (3 menit)

### 2.1 Buka Authentication

1. Anda sekarang di Firebase Console Dashboard
2. Di menu sebelah kiri, cari dan klik **"Authentication"**
3. Atau klik card "Authentication" di tengah layar

```
┌─────────────────────────────────────────┐
│  Firebase Console                       │
│  ┌─────────┐  ┌──────────────────────┐ │
│  │ Menu    │  │  Dashboard           │ │
│  │         │  │                      │ │
│  │ 🏠 Home │  │  Get started by      │ │
│  │ 🔐 Auth │  │  adding Firebase to  │ │
│  │ 📊 Fire │  │  your app            │ │
│  │ 💾 Stor │  │                      │ │
│  └─────────┘  └──────────────────────┘ │
└─────────────────────────────────────────┘
```

### 2.2 Get Started

1. Klik tombol **"Get started"** di halaman Authentication
2. Anda akan masuk ke halaman Sign-in method

```
┌─────────────────────────────────────────┐
│  Authentication                         │
│                                         │
│  Add Firebase Authentication to your   │
│  app to support user sign-in           │
│                                         │
│  [Get started]                          │
└─────────────────────────────────────────┘
```

### 2.3 Enable Email/Password

1. Anda akan melihat tab **"Sign-in method"**
2. Scroll ke bawah, cari **"Email/Password"**
3. Klik pada baris "Email/Password"

```
┌─────────────────────────────────────────┐
│  Sign-in method                         │
│                                         │
│  Sign-in providers                      │
│  ┌─────────────────────────────────┐  │
│  │ Email/Password        [Disabled]│  │ ← Klik ini
│  │ Phone                 [Disabled]│  │
│  │ Google                [Disabled]│  │
│  │ Facebook              [Disabled]│  │
│  └─────────────────────────────────┘  │
└─────────────────────────────────────────┘
```

### 2.4 Enable Provider

1. Dialog akan muncul
2. Toggle **"Enable"** menjadi ON (biru)
3. **JANGAN** centang "Email link (passwordless sign-in)"
4. Klik tombol **"Save"**

```
┌─────────────────────────────────────────┐
│  Email/Password                         │
│                                         │
│  Enable                                 │
│  ┌─────────────────────────────────┐  │
│  │ [Toggle ON] ●───────            │  │
│  └─────────────────────────────────┘  │
│                                         │
│  ☐ Email link (passwordless sign-in)   │
│                                         │
│  [Cancel]  [Save]                       │
└─────────────────────────────────────────┘
```

### 2.5 Verifikasi

1. Setelah save, Anda akan kembali ke halaman Sign-in method
2. "Email/Password" sekarang menunjukkan **"Enabled"** (hijau)
3. ✅ Authentication sudah siap!

```
┌─────────────────────────────────────────┐
│  Sign-in providers                      │
│  ┌─────────────────────────────────┐  │
│  │ Email/Password        [Enabled] │  │ ← Sudah enabled!
│  │ Phone                 [Disabled]│  │
│  └─────────────────────────────────┘  │
└─────────────────────────────────────────┘
```

---

## STEP 3: Setup Firestore Database (4 menit)

### 3.1 Buka Firestore Database

1. Di menu sebelah kiri, klik **"Firestore Database"**
2. Atau cari icon database 📊

```
┌─────────────────────────────────────────┐
│  Menu                                   │
│  ┌─────────────────────────────────┐  │
│  │ 🏠 Project Overview             │  │
│  │ 🔐 Authentication               │  │
│  │ 📊 Firestore Database           │  │ ← Klik ini
│  │ 💾 Storage                      │  │
│  └─────────────────────────────────┘  │
└─────────────────────────────────────────┘
```

### 3.2 Create Database

1. Klik tombol **"Create database"**
2. Dialog akan muncul

```
┌─────────────────────────────────────────┐
│  Cloud Firestore                        │
│                                         │
│  Store and sync data for client- and   │
│  server-side development                │
│                                         │
│  [Create database]                      │
└─────────────────────────────────────────┘
```

### 3.3 Pilih Security Rules

**Dialog Step 1:**

1. Anda akan ditanya: "Start in production mode or test mode?"
2. **PILIH:** "Start in **production mode**" (recommended)
3. Klik **"Next"**

```
┌─────────────────────────────────────────┐
│  Create database                        │
│  Step 1                                 │
│                                         │
│  ⚪ Start in test mode                  │
│     (Not secure, for testing only)      │
│                                         │
│  ⦿ Start in production mode             │ ← Pilih ini
│     (Secure, recommended)               │
│                                         │
│  [Next]                                 │
└─────────────────────────────────────────┘
```

### 3.4 Pilih Lokasi Server

**Dialog Step 2:**

1. Pilih lokasi server terdekat
2. **Recommended untuk Indonesia:** `asia-southeast1` (Singapore)
3. **Alternatif:** `asia-southeast2` (Jakarta) - jika tersedia
4. Klik **"Enable"**

```
┌─────────────────────────────────────────┐
│  Create database                        │
│  Step 2                                 │
│                                         │
│  Cloud Firestore location               │
│  ┌─────────────────────────────────┐  │
│  │ ▼ asia-southeast1 (Singapore)   │  │ ← Pilih ini
│  └─────────────────────────────────┘  │
│                                         │
│  ⚠ This cannot be changed later         │
│                                         │
│  [Enable]                               │
└─────────────────────────────────────────┘
```

### 3.5 Tunggu Database Dibuat

1. Firebase akan setup Firestore
2. Tunggu 10-30 detik
3. Anda akan melihat halaman Firestore Database

```
┌─────────────────────────────────────────┐
│  Provisioning Cloud Firestore...        │
│                                         │
│  ⏳ Creating database                   │
│  ⏳ Setting up security rules           │
│  ⏳ Done!                               │
└─────────────────────────────────────────┘
```

### 3.6 Verifikasi

1. Anda sekarang di halaman Firestore Database
2. Anda akan melihat tab: Data, Rules, Indexes, Usage
3. Database masih kosong (normal)
4. ✅ Firestore sudah siap!

```
┌─────────────────────────────────────────┐
│  Cloud Firestore                        │
│  [Data] [Rules] [Indexes] [Usage]       │
│                                         │
│  No documents yet                       │
│  Start by creating a collection         │
│                                         │
│  [+ Start collection]                   │
└─────────────────────────────────────────┘
```

---

## STEP 4: Setup Storage (3 menit)

### 4.1 Buka Storage

1. Di menu sebelah kiri, klik **"Storage"**
2. Atau cari icon folder 💾

```
┌─────────────────────────────────────────┐
│  Menu                                   │
│  ┌─────────────────────────────────┐  │
│  │ 🏠 Project Overview             │  │
│  │ 🔐 Authentication               │  │
│  │ 📊 Firestore Database           │  │
│  │ 💾 Storage                      │  │ ← Klik ini
│  └─────────────────────────────────┘  │
└─────────────────────────────────────────┘
```

### 4.2 Get Started

1. Klik tombol **"Get started"**
2. Dialog akan muncul

```
┌─────────────────────────────────────────┐
│  Cloud Storage                          │
│                                         │
│  Store and serve user-generated         │
│  content like photos and videos         │
│                                         │
│  [Get started]                          │
└─────────────────────────────────────────┘
```

### 4.3 Security Rules

**Dialog Step 1:**

1. Anda akan melihat default security rules
2. **JANGAN UBAH** rules ini (kita akan update nanti)
3. Klik **"Next"**

```
┌─────────────────────────────────────────┐
│  Set up Cloud Storage                   │
│  Step 1                                 │
│                                         │
│  Security rules for Cloud Storage       │
│  ┌─────────────────────────────────┐  │
│  │ rules_version = '2';            │  │
│  │ service firebase.storage {      │  │
│  │   match /b/{bucket}/o {         │  │
│  │     match /{allPaths=**} {      │  │
│  │       allow read, write:        │  │
│  │         if request.auth != null;│  │
│  │     }                           │  │
│  │   }                             │  │
│  │ }                               │  │
│  └─────────────────────────────────┘  │
│                                         │
│  [Next]                                 │
└─────────────────────────────────────────┘
```

### 4.4 Pilih Lokasi

**Dialog Step 2:**

1. Pilih lokasi yang **SAMA** dengan Firestore
2. **Pilih:** `asia-southeast1` (Singapore)
3. Klik **"Done"**

```
┌─────────────────────────────────────────┐
│  Set up Cloud Storage                   │
│  Step 2                                 │
│                                         │
│  Cloud Storage location                 │
│  ┌─────────────────────────────────┐  │
│  │ ▼ asia-southeast1 (Singapore)   │  │ ← Sama dengan Firestore
│  └─────────────────────────────────┘  │
│                                         │
│  ⚠ This cannot be changed later         │
│                                         │
│  [Done]                                 │
└─────────────────────────────────────────┘
```

### 4.5 Verifikasi

1. Storage bucket sudah dibuat
2. Anda akan melihat halaman Storage Files
3. Bucket masih kosong (normal)
4. ✅ Storage sudah siap!

```
┌─────────────────────────────────────────┐
│  Storage                                │
│  [Files] [Rules] [Usage]                │
│                                         │
│  gs://sistem-magang-smk.appspot.com    │
│                                         │
│  No files yet                           │
│  Upload your first file                 │
│                                         │
│  [Upload file]                          │
└─────────────────────────────────────────┘
```

---

## STEP 5: Dapatkan Firebase Configuration (5 menit)

### 5.1 Buka Project Settings

1. Klik icon **⚙️ (gear/roda gigi)** di menu sebelah kiri atas
2. Klik **"Project settings"**

```
┌─────────────────────────────────────────┐
│  ⚙️ Project settings                    │
│  👥 Users and permissions               │
│  💳 Usage and billing                   │
│  🔗 Integrations                        │
└─────────────────────────────────────────┘
```

### 5.2 Scroll ke Bawah

1. Anda akan masuk ke halaman Project settings
2. Tab "General" sudah terpilih
3. **Scroll ke bawah** sampai bagian "Your apps"

```
┌─────────────────────────────────────────┐
│  Project settings                       │
│  [General] [Service accounts] [...]     │
│                                         │
│  Project name: sistem-magang-smk        │
│  Project ID: sistem-magang-smk-xxxxx    │
│                                         │
│  ↓ Scroll ke bawah ↓                    │
└─────────────────────────────────────────┘
```

### 5.3 Tambah Web App

1. Di bagian "Your apps", Anda akan melihat:
   - iOS icon
   - Android icon
   - **Web icon (</>)** ← Klik ini
2. Klik icon **</>** (Web)

```
┌─────────────────────────────────────────┐
│  Your apps                              │
│                                         │
│  There are no apps in your project      │
│                                         │
│  [iOS]  [Android]  [</>]  [Unity]       │
│                     ↑                   │
│                  Klik ini               │
└─────────────────────────────────────────┘
```

### 5.4 Register App

**Dialog akan muncul:**

1. **App nickname:** Ketik `Sistem Magang Web`
2. **☑ Also set up Firebase Hosting:** CENTANG ini
3. Klik **"Register app"**

```
┌─────────────────────────────────────────┐
│  Add Firebase to your web app           │
│                                         │
│  App nickname                           │
│  ┌─────────────────────────────────┐  │
│  │ Sistem Magang Web               │  │
│  └─────────────────────────────────┘  │
│                                         │
│  ☑ Also set up Firebase Hosting         │
│                                         │
│  [Register app]                         │
└─────────────────────────────────────────┘
```

### 5.5 Copy Firebase Config

**INI YANG PALING PENTING!**

1. Setelah register, Anda akan melihat Firebase configuration
2. **COPY SEMUA CODE** di dalam `firebaseConfig`
3. Simpan di Notepad atau text editor

```javascript
// Your web app's Firebase configuration
const firebaseConfig = {
  apiKey: "AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",
  authDomain: "sistem-magang-smk-xxxxx.firebaseapp.com",
  projectId: "sistem-magang-smk-xxxxx",
  storageBucket: "sistem-magang-smk-xxxxx.appspot.com",
  messagingSenderId: "123456789012",
  appId: "1:123456789012:web:xxxxxxxxxxxxx"
};
```

**COPY 6 NILAI INI:**
- ✅ `apiKey`
- ✅ `authDomain`
- ✅ `projectId`
- ✅ `storageBucket`
- ✅ `messagingSenderId`
- ✅ `appId`

### 5.6 Continue to Console

1. Klik **"Continue to console"**
2. Anda akan kembali ke Project settings

```
┌─────────────────────────────────────────┐
│  Add Firebase SDK                       │
│                                         │
│  [Firebase config code shown above]     │
│                                         │
│  [Continue to console]                  │
└─────────────────────────────────────────┘
```

---

## STEP 6: Masukkan Config ke Aplikasi (2 menit)

### 6.1 Buka File main.dart

1. Buka VS Code atau editor Anda
2. Buka file: `lib/main.dart`
3. Cari baris 14-21 (bagian Firebase.initializeApp)

### 6.2 Ganti Configuration

**SEBELUM (Template):**
```dart
await Firebase.initializeApp(
  options: const FirebaseOptions(
    apiKey: "YOUR_API_KEY",              // ← Ganti
    authDomain: "YOUR_AUTH_DOMAIN",      // ← Ganti
    projectId: "YOUR_PROJECT_ID",        // ← Ganti
    storageBucket: "YOUR_STORAGE_BUCKET", // ← Ganti
    messagingSenderId: "YOUR_MESSAGING_SENDER_ID", // ← Ganti
    appId: "YOUR_APP_ID",                // ← Ganti
  ),
);
```

**SESUDAH (Contoh dengan config Anda):**
```dart
await Firebase.initializeApp(
  options: const FirebaseOptions(
    apiKey: "AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",
    authDomain: "sistem-magang-smk-xxxxx.firebaseapp.com",
    projectId: "sistem-magang-smk-xxxxx",
    storageBucket: "sistem-magang-smk-xxxxx.appspot.com",
    messagingSenderId: "123456789012",
    appId: "1:123456789012:web:xxxxxxxxxxxxx",
  ),
);
```

### 6.3 Save File

1. Tekan `Ctrl + S` (Windows) atau `Cmd + S` (Mac)
2. File tersimpan
3. ✅ Konfigurasi selesai!

---

## ✅ CHECKLIST - Pastikan Semua Sudah Selesai

Centang semua item ini:

- [ ] ✅ Firebase Project sudah dibuat
- [ ] ✅ Authentication (Email/Password) sudah enabled
- [ ] ✅ Firestore Database sudah dibuat (production mode)
- [ ] ✅ Storage sudah dibuat
- [ ] ✅ Web app sudah diregister
- [ ] ✅ Firebase config sudah dicopy
- [ ] ✅ Config sudah dimasukkan ke `lib/main.dart`
- [ ] ✅ File sudah disave

---

## 🎯 Langkah Selanjutnya

Setelah semua checklist di atas selesai, lanjut ke:

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Run Aplikasi
```bash
flutter run -d chrome
```

### 3. Setup Security Rules
Lihat file `DATABASE_SCHEMA.md` untuk security rules lengkap

### 4. Buat Admin User
Lihat file `SETUP_GUIDE.md` bagian "Langkah 4: Buat Admin User"

---

## ❓ Troubleshooting

### Error: "Firebase not initialized"
**Solusi:** Pastikan Firebase config di `lib/main.dart` sudah benar

### Error: "Permission denied"
**Solusi:** Setup security rules di Firestore dan Storage

### Error: "Module not found"
**Solusi:** Jalankan `flutter pub get`

### Aplikasi tidak bisa login
**Solusi:** 
1. Cek Authentication sudah enabled
2. Cek Firebase config sudah benar
3. Cek koneksi internet

---

## 📞 Butuh Bantuan?

Jika ada yang tidak jelas:
1. Baca ulang step yang bermasalah
2. Cek screenshot/diagram
3. Lihat file `SETUP_GUIDE.md` untuk detail tambahan
4. Cek dokumentasi Firebase: https://firebase.google.com/docs

---

**🎉 Selamat! Firebase Anda sudah siap digunakan!**

Lanjut ke langkah berikutnya untuk menjalankan aplikasi.
