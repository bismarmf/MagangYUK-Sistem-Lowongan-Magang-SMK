# 🚀 Langkah Selanjutnya - Setup Firebase Config

Berdasarkan progress terakhir, Anda sudah berhasil:

✅ **SELESAI:**
1. ✅ Buat Firebase Project "sistem-magang-smk"
2. ✅ Enable Authentication (Email/Password)
3. ✅ Setup Firestore Database (lokasi: asia-southeast1 - Singapore)
4. ✅ **Ubah aplikasi untuk pakai link eksternal (Google Drive/Dropbox)**

---

## 📋 Yang Masih Perlu Dilakukan:

### **STEP 1: Dapatkan Firebase Configuration (PENTING!)**

Ini adalah langkah PALING PENTING! Tanpa config ini, aplikasi tidak bisa connect ke Firebase.

**Cara:**
1. Buka Firebase Console: https://console.firebase.google.com/
2. Pilih project "sistem-magang-smk"
3. Klik icon **⚙️ (Settings)** di kiri atas
4. Pilih **"Project settings"**
5. Scroll ke bawah sampai bagian **"Your apps"**
6. Klik icon **</>** (Web)
7. Isi nickname: "Sistem Magang Web"
8. Centang "Also set up Firebase Hosting"
9. Klik **"Register app"**
10. **COPY** Firebase configuration yang muncul

**Contoh config yang akan Anda dapat:**
```javascript
const firebaseConfig = {
  apiKey: "AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",
  authDomain: "sistem-magang-smk-xxxxx.firebaseapp.com",
  projectId: "sistem-magang-smk-xxxxx",
  storageBucket: "sistem-magang-smk-xxxxx.appspot.com",
  messagingSenderId: "123456789012",
  appId: "1:123456789012:web:xxxxxxxxxxxxx"
};
```

---

### **STEP 2: Masukkan Config ke Aplikasi Flutter**

**File yang perlu diedit:** `lib/main.dart`

**Cari baris 14-21** dan ganti dengan config Anda:

```dart
await Firebase.initializeApp(
  options: const FirebaseOptions(
    apiKey: "PASTE_API_KEY_ANDA_DISINI",
    authDomain: "PASTE_AUTH_DOMAIN_ANDA_DISINI",
    projectId: "PASTE_PROJECT_ID_ANDA_DISINI",
    storageBucket: "PASTE_STORAGE_BUCKET_ANDA_DISINI",
    messagingSenderId: "PASTE_MESSAGING_SENDER_ID_ANDA_DISINI",
    appId: "PASTE_APP_ID_ANDA_DISINI",
  ),
);
```

**Contoh setelah diganti:**
```dart
await Firebase.initializeApp(
  options: const FirebaseOptions(
    apiKey: "AIzaSyABC123XYZ789...",
    authDomain: "sistem-magang-smk-ade8a.firebaseapp.com",
    projectId: "sistem-magang-smk-ade8a",
    storageBucket: "sistem-magang-smk-ade8a.appspot.com",
    messagingSenderId: "159165348468",
    appId: "1:159165348468:web:abc123xyz789",
  ),
);
```

---

### **STEP 3: Install Dependencies**

Buka terminal di VS Code dan jalankan:

```bash
flutter pub get
```

Tunggu sampai selesai (biasanya 1-2 menit).

---

### **STEP 4: Setup Firestore Security Rules**

**Cara:**
1. Buka Firebase Console
2. Pilih project "sistem-magang-smk"
3. Klik **"Firestore Database"** di menu kiri
4. Klik tab **"Rules"**
5. **COPY** rules di bawah ini dan **PASTE** ke editor:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Helper functions
    function isSignedIn() {
      return request.auth != null;
    }
    
    function isOwner(userId) {
      return request.auth.uid == userId;
    }
    
    function isAdmin() {
      return isSignedIn() && 
             get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
    
    // Users collection
    match /users/{userId} {
      allow read: if isSignedIn();
      allow create: if isSignedIn();
      allow update: if isOwner(userId) || isAdmin();
      allow delete: if isAdmin();
    }
    
    // Companies collection
    match /companies/{companyId} {
      allow read: if isSignedIn();
      allow create, update, delete: if isAdmin();
    }
    
    // Internships collection
    match /internships/{internshipId} {
      allow read: if isSignedIn();
      allow create, update, delete: if isAdmin();
    }
    
    // Applications collection
    match /applications/{applicationId} {
      allow read: if isSignedIn() && 
                     (isOwner(resource.data.studentId) || isAdmin());
      allow create: if isSignedIn() && isOwner(request.resource.data.studentId);
      allow update: if isAdmin();
      allow delete: if isAdmin();
    }
  }
}
```

6. Klik **"Publish"**

---

### **STEP 5: Run Aplikasi**

Setelah semua setup selesai, jalankan aplikasi:

```bash
flutter run -d chrome
```

Atau klik tombol **Run** di VS Code.

---

### **STEP 6: Buat Admin User Pertama**

Setelah aplikasi berjalan:

1. **Register** sebagai user baru
2. Buka **Firebase Console** → **Firestore Database**
3. Cari collection **"users"**
4. Cari document dengan email Anda
5. Klik **Edit** (icon pensil)
6. Ubah field **"role"** dari `"student"` menjadi `"admin"`
7. Klik **"Update"**
8. **Logout** dari aplikasi
9. **Login** lagi
10. Sekarang Anda bisa akses Admin Dashboard!

---

## 🎯 Checklist Lengkap:

- [ ] Dapatkan Firebase Config dari Firebase Console
- [ ] Masukkan config ke `lib/main.dart`
- [ ] Run `flutter pub get`
- [ ] Setup Firestore Security Rules
- [ ] Run aplikasi dengan `flutter run -d chrome`
- [ ] Register user pertama
- [ ] Ubah role menjadi admin di Firestore
- [ ] Login sebagai admin
- [ ] Test semua fitur

---

## 📤 Cara Upload Dokumen (PENTING!)

Aplikasi ini menggunakan **link eksternal** untuk dokumen (bukan Firebase Storage).

**Siswa harus:**
1. Upload CV/dokumen ke **Google Drive** atau **Dropbox**
2. Dapatkan **link yang bisa diakses** (Anyone with the link)
3. Paste link ke form lamaran

**Panduan lengkap:** Lihat file `CARA_UPLOAD_GOOGLE_DRIVE.md`

---

## 📚 Dokumentasi Lengkap:

Untuk panduan lebih detail, lihat file:
- **`CARA_UPLOAD_GOOGLE_DRIVE.md`** - **BARU!** Panduan upload dokumen ke Google Drive
- **`FIREBASE_SETUP_STEP_BY_STEP.md`** - Panduan Firebase step-by-step dengan diagram
- **`SETUP_GUIDE.md`** - Panduan instalasi lengkap
- **`DATABASE_SCHEMA.md`** - Schema database & security rules
- **`README.md`** - Overview aplikasi

---

## ❓ Butuh Bantuan?

Jika ada yang tidak jelas atau error:
1. Baca file `FIREBASE_SETUP_STEP_BY_STEP.md`
2. Cek error message di terminal
3. Pastikan semua config sudah benar
4. Pastikan Firebase project sudah aktif

---

## 🎉 Setelah Selesai:

Aplikasi Anda akan memiliki fitur:
- ✅ Login/Register siswa
- ✅ Browse lowongan magang
- ✅ Submit lamaran dengan **link dokumen** (Google Drive/Dropbox)
- ✅ Track status lamaran
- ✅ Admin dashboard
- ✅ Review & approve lamaran
- ✅ Manage data

**Keuntungan pakai link eksternal:**
- ✅ Tidak perlu Firebase Storage (hemat biaya)
- ✅ Tidak perlu upgrade billing
- ✅ Siswa lebih familiar dengan Google Drive
- ✅ Lebih fleksibel (bisa ganti dokumen kapan saja)

---

**Selamat! Sistem Pengajuan Magang SMK Anda siap digunakan!** 🚀
