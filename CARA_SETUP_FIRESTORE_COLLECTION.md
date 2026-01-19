# Cara Setup Firestore Collection untuk Login

## Langkah 1: Buka Firebase Console

1. Buka browser, kunjungi: https://console.firebase.google.com
2. Login dengan akun Google Anda
3. Pilih project: **sistem-magang-smk-ade8a**

## Langkah 2: Buat User di Authentication (Wajib Dulu!)

### A. Masuk ke Authentication
1. Di menu kiri, klik **Authentication**
2. Klik tab **Users**
3. Klik tombol **Add user** (tombol biru di kanan atas)

### B. Buat User Student
1. Isi form:
   - **Email**: `student@test.com`
   - **Password**: `test123456`
2. Klik **Add user**
3. **PENTING**: Copy **User UID** yang muncul (contoh: `abc123xyz456`)
   - UID ini akan digunakan sebagai Document ID di Firestore

### C. Buat User Admin
1. Klik **Add user** lagi
2. Isi form:
   - **Email**: `admin@test.com`
   - **Password**: `admin123456`
3. Klik **Add user**
4. **PENTING**: Copy **User UID** yang muncul

## Langkah 3: Buat Collection di Firestore

### A. Masuk ke Firestore Database
1. Di menu kiri, klik **Firestore Database**
2. Jika belum ada database, klik **Create database**
   - Pilih **Start in test mode** (untuk development)
   - Pilih location: **asia-southeast2 (Jakarta)**
   - Klik **Enable**

### B. Buat Collection "users"
1. Klik tombol **Start collection** (atau **+ Start collection**)
2. Di popup yang muncul:
   - **Collection ID**: ketik `users`
   - Klik **Next**

### C. Buat Document untuk Student
1. **Document ID**: Paste UID student yang tadi di-copy (contoh: `abc123xyz456`)
   - ATAU klik **Auto-ID** jika lupa UID-nya
2. Tambahkan Fields (klik **Add field** untuk setiap field):

   **Field 1:**
   - Field: `email`
   - Type: `string`
   - Value: `student@test.com`

   **Field 2:**
   - Field: `name`
   - Type: `string`
   - Value: `Test Student`

   **Field 3:**
   - Field: `role`
   - Type: `string`
   - Value: `student` (HARUS lowercase!)

   **Field 4:**
   - Field: `createdAt`
   - Type: `timestamp`
   - Value: (klik icon kalender, pilih tanggal hari ini)

   **Field 5 (Optional):**
   - Field: `school`
   - Type: `string`
   - Value: `SMK Test`

   **Field 6 (Optional):**
   - Field: `major`
   - Type: `string`
   - Value: `Rekayasa Perangkat Lunak`

   **Field 7 (Optional):**
   - Field: `grade`
   - Type: `string`
   - Value: `12`

3. Klik **Save**

### D. Buat Document untuk Admin
1. Di collection **users**, klik **Add document**
2. **Document ID**: Paste UID admin yang tadi di-copy
3. Tambahkan Fields:

   **Field 1:**
   - Field: `email`
   - Type: `string`
   - Value: `admin@test.com`

   **Field 2:**
   - Field: `name`
   - Type: `string`
   - Value: `Admin Test`

   **Field 3:**
   - Field: `role`
   - Type: `string`
   - Value: `admin` (HARUS lowercase!)

   **Field 4:**
   - Field: `createdAt`
   - Type: `timestamp`
   - Value: (klik icon kalender, pilih tanggal hari ini)

4. Klik **Save**

## Langkah 4: Verifikasi Setup

### Cek di Firestore Database
Anda harus melihat struktur seperti ini:

```
📁 users (collection)
  📄 abc123xyz456 (document - student)
    ├─ email: "student@test.com"
    ├─ name: "Test Student"
    ├─ role: "student"
    ├─ createdAt: December 20, 2024 at 10:00:00 AM
    ├─ school: "SMK Test"
    ├─ major: "Rekayasa Perangkat Lunak"
    └─ grade: "12"
  
  📄 def456uvw789 (document - admin)
    ├─ email: "admin@test.com"
    ├─ name: "Admin Test"
    ├─ role: "admin"
    └─ createdAt: December 20, 2024 at 10:00:00 AM
```

## Langkah 5: Deploy Firestore Rules

1. Di Firestore Database, klik tab **Rules**
2. Hapus semua isi yang ada
3. Copy paste isi dari file `FIRESTORE_RULES.txt` di project Anda
4. Klik **Publish**

## Langkah 6: Test Login

Sekarang Anda bisa test login di aplikasi:

### Test Student Login:
```
Email: student@test.com
Password: test123456
```
**Expected**: Masuk ke Student Home Screen

### Test Admin Login:
```
Email: admin@test.com
Password: admin123456
```
**Expected**: Masuk ke Admin Home Screen

## ⚠️ Troubleshooting

### Masalah: "User not found"
**Solusi**: 
- Pastikan user sudah dibuat di **Authentication → Users**
- Cek email dan password benar

### Masalah: "Permission denied"
**Solusi**:
- Deploy Firestore Rules (Langkah 5)
- Pastikan rules mengizinkan read/write untuk authenticated users

### Masalah: Masih kembali ke login screen
**Solusi**:
- Pastikan Document ID di Firestore = User UID di Authentication
- Pastikan field `role` bernilai `"student"` atau `"admin"` (lowercase)
- Cek console untuk error messages

### Masalah: Document ID tidak sama dengan UID
**Solusi**:
1. Hapus document yang salah
2. Buat document baru dengan Document ID = User UID dari Authentication
3. Copy UID dari Authentication → Users → klik user → lihat User UID

## 📸 Screenshot Referensi

Struktur yang benar di Firestore Console:
- Collection name: `users` (lowercase, plural)
- Document ID: Harus sama dengan User UID dari Authentication
- Field `role`: Harus `"student"` atau `"admin"` (lowercase, dalam quotes)
- Field `email`: Harus sama dengan email di Authentication

## Tips Penting

1. **Document ID HARUS sama dengan User UID** dari Authentication
2. **Field `role` HARUS lowercase**: `"student"` bukan `"Student"`
3. **Jangan lupa deploy Firestore Rules** setelah membuat collection
4. **Test dengan akun yang sudah dibuat**, jangan buat akun baru via Register dulu

## Jika Masih Bingung

Anda bisa:
1. Screenshot Firestore Console Anda
2. Screenshot Authentication Users Anda
3. Screenshot error message di aplikasi
4. Saya akan bantu troubleshoot lebih detail
