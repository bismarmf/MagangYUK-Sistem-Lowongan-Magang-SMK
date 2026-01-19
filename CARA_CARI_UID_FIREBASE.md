# Cara Menemukan User UID di Firebase Console

## 🎯 Apa itu UID?
UID (User ID) adalah ID unik yang diberikan Firebase untuk setiap user yang dibuat di Authentication. UID ini HARUS digunakan sebagai Document ID di Firestore.

## 📍 Lokasi UID di Firebase Console

### Metode 1: Dari Halaman Users (PALING MUDAH)

1. **Buka Firebase Console**
   - URL: https://console.firebase.google.com
   - Login dengan akun Google Anda
   - Pilih project: **sistem-magang-smk-ade8a**

2. **Masuk ke Authentication**
   - Di menu kiri, klik **Authentication**
   - Klik tab **Users**

3. **Lihat Daftar Users**
   Anda akan melihat tabel seperti ini:
   ```
   ┌─────────────────────────────────┬──────────────────────┬─────────────────────┐
   │ User UID                        │ Email                │ Created             │
   ├─────────────────────────────────┼──────────────────────┼─────────────────────┤
   │ abc123xyz456def789ghi012jkl345  │ student@test.com     │ Dec 20, 2024        │
   │ mno678pqr901stu234vwx567yza890  │ admin@test.com       │ Dec 20, 2024        │
   └─────────────────────────────────┴──────────────────────┴─────────────────────┘
   ```

4. **Copy UID**
   - Kolom pertama adalah **User UID**
   - Klik pada UID untuk select
   - Tekan Ctrl+C (Windows) atau Cmd+C (Mac) untuk copy
   - Contoh UID: `abc123xyz456def789ghi012jkl345`

### Metode 2: Dari Detail User

1. **Buka Firebase Console → Authentication → Users**

2. **Klik pada user yang ingin Anda lihat**
   - Klik pada baris user (misalnya student@test.com)
   - Akan muncul panel detail di sebelah kanan

3. **Lihat User UID**
   Di panel detail, Anda akan melihat:
   ```
   User details
   ─────────────────────────────
   User UID: abc123xyz456def789ghi012jkl345  [📋 Copy]
   Email: student@test.com
   Created: December 20, 2024
   Last sign-in: Never
   ```

4. **Copy UID**
   - Klik icon 📋 (copy) di sebelah User UID
   - ATAU select text UID dan Ctrl+C / Cmd+C

### Metode 3: Saat Membuat User Baru

1. **Saat Anda klik "Add user" dan mengisi form:**
   ```
   Add user
   ─────────────────
   Email: student@test.com
   Password: ••••••••••
   
   [Cancel]  [Add user]
   ```

2. **Setelah klik "Add user", akan muncul popup sukses:**
   ```
   ✓ User created successfully
   
   User UID: abc123xyz456def789ghi012jkl345
   Email: student@test.com
   
   [OK]
   ```

3. **PENTING: COPY UID INI SEKARANG!**
   - Select dan copy UID sebelum menutup popup
   - Paste di Notepad/Notes untuk digunakan nanti
   - Jika lupa copy, gunakan Metode 1 atau 2 di atas

## 🔄 Cara Menggunakan UID di Firestore

### Langkah 1: Copy UID dari Authentication
```
User UID: abc123xyz456def789ghi012jkl345
          ↑ Copy ini
```

### Langkah 2: Paste sebagai Document ID di Firestore

1. **Buka Firestore Database**
2. **Klik "Start collection" atau "Add document"**
3. **Di field "Document ID":**
   ```
   Document ID: [abc123xyz456def789ghi012jkl345]  ← Paste UID di sini
                 ↑ Paste UID yang tadi di-copy
   ```

4. **Jangan gunakan "Auto-ID"!**
   - Auto-ID akan generate ID random yang berbeda dengan UID
   - Harus manual paste UID dari Authentication

## 📝 Contoh Lengkap

### Skenario: Membuat User Student

**Step 1: Buat User di Authentication**
```
Authentication → Users → Add user
Email: student@test.com
Password: test123456
→ Klik "Add user"
→ Muncul UID: abc123xyz456def789ghi012jkl345
→ COPY UID ini!
```

**Step 2: Buat Document di Firestore**
```
Firestore Database → Start collection
Collection ID: users
→ Next

Document ID: abc123xyz456def789ghi012jkl345  ← Paste UID di sini!
                ↑ HARUS SAMA dengan UID dari Authentication

Fields:
- email: "student@test.com"
- name: "Test Student"
- role: "student"
- createdAt: (timestamp)
→ Save
```

## ❌ Kesalahan Umum

### Kesalahan 1: Menggunakan Auto-ID
```
❌ SALAH:
Document ID: [Auto-ID]  ← Jangan klik ini!
Generated: xyz789abc123  ← ID ini berbeda dengan UID!

✅ BENAR:
Document ID: [abc123xyz456def789ghi012jkl345]  ← Paste UID manual
```

### Kesalahan 2: UID Tidak Sama
```
❌ SALAH:
Authentication UID: abc123xyz456def789ghi012jkl345
Firestore Doc ID:   xyz789abc123def456ghi789jkl012  ← Berbeda!

✅ BENAR:
Authentication UID: abc123xyz456def789ghi012jkl345
Firestore Doc ID:   abc123xyz456def789ghi012jkl345  ← Sama persis!
```

### Kesalahan 3: Typo saat Copy-Paste
```
❌ SALAH:
Copy: abc123xyz456def789ghi012jkl345
Paste: abc123xyz456def789ghi012jkl34  ← Kurang 1 karakter!

✅ BENAR:
Copy: abc123xyz456def789ghi012jkl345
Paste: abc123xyz456def789ghi012jkl345  ← Sama persis, 28 karakter!
```

## 🔍 Cara Verifikasi UID Sudah Benar

### Di Firebase Console:

1. **Buka Authentication → Users**
   - Lihat UID user: `abc123xyz456def789ghi012jkl345`

2. **Buka Firestore Database → users collection**
   - Lihat Document ID: `abc123xyz456def789ghi012jkl345`

3. **Bandingkan:**
   ```
   Authentication UID: abc123xyz456def789ghi012jkl345
   Firestore Doc ID:   abc123xyz456def789ghi012jkl345
                       ↑ HARUS SAMA PERSIS!
   ```

## 💡 Tips

1. **Gunakan Notepad untuk menyimpan UID sementara**
   ```
   Student UID: abc123xyz456def789ghi012jkl345
   Admin UID:   mno678pqr901stu234vwx567yza890
   ```

2. **Copy-paste, jangan ketik manual**
   - UID sangat panjang (28 karakter)
   - Mudah typo jika ketik manual
   - Selalu copy-paste untuk akurasi

3. **Cek panjang UID**
   - UID Firebase biasanya 28 karakter
   - Jika kurang/lebih, kemungkinan salah copy

4. **Simpan UID di dokumentasi**
   - Buat file text untuk menyimpan UID setiap user
   - Berguna untuk referensi nanti

## 🆘 Jika Lupa Copy UID

Tidak masalah! Anda bisa cari lagi:

1. **Buka Authentication → Users**
2. **Klik pada user yang ingin dicari UID-nya**
3. **Copy UID dari panel detail**
4. **Gunakan UID tersebut di Firestore**

## 📞 Masih Bingung?

Jika masih bingung, screenshot:
1. Halaman Authentication → Users (yang menampilkan UID)
2. Halaman Firestore → users collection (yang menampilkan Document ID)
3. Saya akan bantu verifikasi apakah UID sudah benar
