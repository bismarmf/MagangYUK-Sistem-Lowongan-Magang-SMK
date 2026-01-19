# Panduan Melanjutkan dari Screenshot Anda

## ✅ Yang Sudah Benar di Screenshot Anda:

1. ✅ **Collection ID**: `/users` - Sudah benar!
2. ✅ **Document ID**: `1qcgmgy5MuQiwsTEmIseQJMAODy2` - Ini adalah UID yang benar!
3. ✅ Sudah ada 1 field kosong siap diisi

## 📝 Langkah Selanjutnya: Isi Fields

Sekarang Anda perlu menambahkan fields untuk user ini. Ikuti langkah berikut:

### Field 1: email

1. Di kolom **Field** (yang kosong), ketik: `email`
2. **Type** sudah `string` - biarkan saja
3. Di kolom **String** (kotak besar di bawah), ketik: `student@test.com`
4. Klik tombol **➕ Add field** di bawah

### Field 2: name

1. Di kolom **Field** yang baru muncul, ketik: `name`
2. **Type**: pilih `string`
3. Di kolom **String**, ketik: `Test Student`
4. Klik tombol **➕ Add field** lagi

### Field 3: role (PENTING!)

1. Di kolom **Field** yang baru, ketik: `role`
2. **Type**: pilih `string`
3. Di kolom **String**, ketik: `student` (HARUS lowercase!)
4. Klik tombol **➕ Add field** lagi

### Field 4: createdAt

1. Di kolom **Field** yang baru, ketik: `createdAt`
2. **Type**: GANTI ke `timestamp` (klik dropdown, pilih timestamp)
3. Akan muncul date picker - pilih tanggal hari ini
4. JANGAN klik Add field lagi (ini field terakhir)

### Field 5-7: Optional (Untuk Student)

Jika ini akun student, tambahkan juga:

**Field 5: school**
- Field: `school`
- Type: `string`
- Value: `SMK Test`

**Field 6: major**
- Field: `major`
- Type: `string`
- Value: `Rekayasa Perangkat Lunak`

**Field 7: grade**
- Field: `grade`
- Type: `string`
- Value: `12`

## 💾 Simpan Document

Setelah semua fields diisi, klik tombol **Save** di kanan bawah.

## 📋 Hasil Akhir yang Diharapkan

Setelah save, Anda akan melihat document seperti ini di Firestore:

```
📁 users
  📄 1qcgmgy5MuQiwsTEmIseQJMAODy2
    ├─ email: "student@test.com"
    ├─ name: "Test Student"
    ├─ role: "student"
    ├─ createdAt: December 20, 2024 at 10:00:00 AM
    ├─ school: "SMK Test"
    ├─ major: "Rekayasa Perangkat Lunak"
    └─ grade: "12"
```

## 🔄 Untuk User Kedua (Admin)

Setelah save document pertama, ulangi proses untuk admin:

1. Klik **Add document** di collection users
2. Document ID: Paste UID admin dari Authentication
3. Tambahkan fields:
   - `email`: `admin@test.com`
   - `name`: `Admin Test`
   - `role`: `admin` (lowercase!)
   - `createdAt`: (timestamp hari ini)
4. Klik **Save**

## ⚠️ Hal Penting

### Document ID Harus Sama dengan UID di Authentication!

Pastikan Document ID `1qcgmgy5MuQiwsTEmIseQJMAODy2` ini sama dengan User UID di Authentication:

1. Buka tab baru: Authentication → Users
2. Cari user dengan email yang sesuai
3. Lihat User UID-nya
4. Harus sama persis dengan Document ID di Firestore!

### Field "role" Harus Lowercase!

```
❌ SALAH: "Student" atau "STUDENT"
✅ BENAR: "student"

❌ SALAH: "Admin" atau "ADMIN"
✅ BENAR: "admin"
```

## 🧪 Setelah Selesai Setup

1. **Deploy Firestore Rules**
   - Firestore Database → Rules tab
   - Copy paste dari file `FIRESTORE_RULES.txt`
   - Klik Publish

2. **Test Login di Aplikasi**
   ```
   Email: student@test.com
   Password: (password yang Anda set di Authentication)
   ```

3. **Expected Result:**
   - Muncul SnackBar hijau "Berhasil masuk"
   - Navigasi ke Student Home Screen
   - Tidak bisa back ke login screen

## 🆘 Jika Ada Masalah

### Masalah: Masih kembali ke login screen
**Cek:**
1. Document ID = User UID? (harus sama persis!)
2. Field `role` = `"student"` atau `"admin"`? (lowercase!)
3. Firestore Rules sudah di-deploy?

### Masalah: Error "Permission denied"
**Solusi:**
- Deploy Firestore Rules dari file `FIRESTORE_RULES.txt`

### Masalah: Error "User not found"
**Solusi:**
- Pastikan user sudah dibuat di Authentication
- Email dan password benar

## 📞 Langkah Berikutnya

Setelah mengikuti panduan ini:
1. Save document di Firestore
2. Buat document kedua untuk admin (jika belum)
3. Deploy Firestore Rules
4. Test login di aplikasi
5. Jika masih ada masalah, screenshot error message dan saya akan bantu
