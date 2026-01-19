# Cara Test Login Setelah Perbaikan

## Persiapan Testing

### 1. Pastikan Firebase Sudah Dikonfigurasi
Sebelum testing, pastikan:
- ✅ Firebase Authentication sudah diaktifkan (Email/Password method)
- ✅ Firestore Database sudah dibuat
- ✅ Firestore Rules sudah di-deploy
- ✅ File `google-services.json` sudah ada di `android/app/`

### 2. Buat Akun Test di Firebase Console

#### Cara Membuat User Test:
1. Buka Firebase Console: https://console.firebase.google.com
2. Pilih project: `sistem-magang-smk-ade8a`
3. Klik **Authentication** di menu kiri
4. Klik tab **Users**
5. Klik **Add User**
6. Masukkan:
   - Email: `student@test.com`
   - Password: `test123456`
7. Klik **Add User**

#### Buat User Document di Firestore:
1. Klik **Firestore Database** di menu kiri
2. Klik **Start Collection**
3. Collection ID: `users`
4. Document ID: (copy UID dari Authentication)
5. Tambahkan fields:
   ```
   email: "student@test.com"
   name: "Test Student"
   role: "student"
   createdAt: (timestamp) now
   ```
6. Klik **Save**

Ulangi untuk akun admin:
- Email: `admin@test.com`
- Password: `admin123456`
- Role: `admin`

## Cara Testing

### Test 1: Login dengan Akun Student
1. Jalankan aplikasi: `flutter run`
2. Di login screen, masukkan:
   - Email: `student@test.com`
   - Password: `test123456`
3. Klik tombol **Masuk**
4. **Expected Result:**
   - ✅ Muncul SnackBar hijau "Berhasil masuk"
   - ✅ Navigasi ke `StudentHomeScreen`
   - ✅ Tidak bisa kembali ke login screen dengan tombol back

### Test 2: Login dengan Akun Admin
1. Logout dari aplikasi (jika sudah login)
2. Di login screen, masukkan:
   - Email: `admin@test.com`
   - Password: `admin123456`
3. Klik tombol **Masuk**
4. **Expected Result:**
   - ✅ Muncul SnackBar hijau "Berhasil masuk"
   - ✅ Navigasi ke `AdminHomeScreen`
   - ✅ Tidak bisa kembali ke login screen dengan tombol back

### Test 3: Login dengan Kredensial Salah
1. Di login screen, masukkan:
   - Email: `wrong@test.com`
   - Password: `wrongpassword`
2. Klik tombol **Masuk**
3. **Expected Result:**
   - ✅ Muncul SnackBar merah dengan pesan error
   - ✅ Tetap di login screen
   - ✅ Bisa mencoba login lagi

### Test 4: Validasi Form
1. Coba submit form kosong
2. **Expected Result:**
   - ✅ Muncul error "Email tidak boleh kosong"
   - ✅ Muncul error "Password tidak boleh kosong"

3. Coba dengan email tidak valid: `test`
4. **Expected Result:**
   - ✅ Muncul error "Email tidak valid"

5. Coba dengan password kurang dari 6 karakter: `12345`
6. **Expected Result:**
   - ✅ Muncul error "Password minimal 6 karakter"

## Troubleshooting

### Masalah 1: Masih Kembali ke Login Screen
**Kemungkinan Penyebab:**
- User document tidak ada di Firestore
- Role tidak sesuai dengan konstanta di `AppConstants`

**Solusi:**
1. Cek Firestore Console, pastikan user document ada
2. Pastikan field `role` bernilai `"student"` atau `"admin"` (lowercase)
3. Cek file `lib/utils/constants.dart`:
   ```dart
   static const String roleStudent = 'student';
   static const String roleAdmin = 'admin';
   ```

### Masalah 2: Error "User not found"
**Kemungkinan Penyebab:**
- User belum dibuat di Firebase Authentication

**Solusi:**
1. Buka Firebase Console → Authentication
2. Pastikan user dengan email tersebut ada
3. Jika tidak ada, buat user baru

### Masalah 3: Error "Permission denied"
**Kemungkinan Penyebab:**
- Firestore Rules belum di-deploy atau salah

**Solusi:**
1. Buka Firebase Console → Firestore Database → Rules
2. Copy isi file `FIRESTORE_RULES.txt`
3. Paste ke Rules editor
4. Klik **Publish**

### Masalah 4: Loading Terus-Menerus
**Kemungkinan Penyebab:**
- Koneksi internet bermasalah
- Firebase belum terinisialisasi dengan benar

**Solusi:**
1. Cek koneksi internet
2. Restart aplikasi
3. Cek console untuk error messages
4. Pastikan Firebase credentials di `lib/main.dart` benar

### Masalah 5: Error "Network request failed"
**Kemungkinan Penyebab:**
- Tidak ada koneksi internet
- Firebase project tidak aktif

**Solusi:**
1. Cek koneksi internet
2. Buka Firebase Console, pastikan project aktif
3. Cek billing status (jika menggunakan Blaze plan)

## Debug Mode

Untuk melihat log detail saat login:

1. Buka file `lib/services/auth_service.dart`
2. Perhatikan output `print()` di console
3. Cek error messages yang muncul

Contoh log yang normal:
```
I/flutter: Signing in with email: student@test.com
I/flutter: User signed in successfully
I/flutter: User data loaded: {name: Test Student, role: student}
```

## Checklist Sebelum Deploy

- [ ] Test login dengan akun student berhasil
- [ ] Test login dengan akun admin berhasil
- [ ] Test login dengan kredensial salah menampilkan error
- [ ] Test validasi form berfungsi
- [ ] Test tidak bisa back ke login screen setelah login
- [ ] Test logout dan login kembali berfungsi
- [ ] Firebase Authentication enabled
- [ ] Firestore Rules deployed
- [ ] User documents ada di Firestore dengan role yang benar

## Kontak Support

Jika masih ada masalah setelah mengikuti panduan ini:
1. Screenshot error message
2. Copy log dari console
3. Cek file `TODO_LOGIN_FIX.md` untuk detail perubahan yang sudah dilakukan
